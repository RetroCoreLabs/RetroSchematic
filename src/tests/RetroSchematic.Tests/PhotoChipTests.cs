//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chips stored on a board photo: found, checked by a person, print read by a reader.
    /// </summary>
    [TestFixture]
    public sealed class PhotoChipTests
    {
        private static SheetEditor Editor()
        {
            Netlist n = NetlistReader.Parse("{\"format\":\"nd-netlist\",\"formatVersion\":1,\"sheet\":{\"id\":\"t\",\"title\":\"t\"},\"parts\":[],\"nets\":[],"
                + "\"photos\":[{\"file\":\"front.jpg\",\"side\":\"component\"}]}");
            return new SheetEditor(n, null);
        }

        [Test]
        public void Finding_Again_KeepsThePrintOfAnUncheckedChip_ButNotOneReadOffTwoChips()
        {
            SheetEditor e = Editor();
            e.StorePhotoChips(0, new List<PhotoChip>
            {
                new() { X = 0, Y = 0, Width = 50, Height = 120, Code = "1A" },
                new() { X = 100, Y = 0, Width = 50, Height = 250, Code = "3A" },
            });
            e.SetPhotoChip(0, 0, new PhotoChip { Print = "F 74157PC", PrintBy = "a reader" }, null);
            e.SetPhotoChip(0, 1, new PhotoChip { Print = "SN7404N | F 74157PC", PrintBy = "a reader" }, null);
            // found again: 1A about the same, the two-chip box at 3A now two boxes
            e.StorePhotoChips(0, new List<PhotoChip>
            {
                new() { X = 2, Y = 1, Width = 48, Height = 118, Code = "1A" },
                new() { X = 100, Y = 0, Width = 50, Height = 120, Code = "3A" },
                new() { X = 100, Y = 130, Width = 50, Height = 120, Code = "3B" },
            });
            List<PhotoChip> chips = e.Root.Photos![0].Chips!;
            Assert.That(chips, Has.Count.EqualTo(3));
            Assert.That((chips[0].Print, chips[0].PrintBy), Is.EqualTo(("F 74157PC", "a reader")), "the print stays with the chip found again");
            Assert.That(chips[1].Print, Is.Null, "a print read off two chips belongs to neither half");
            Assert.That(chips[2].Print, Is.Null);
        }

        [Test]
        public void Finding_AgainKeepsWhatAPersonDecided_AndLeavesOutAFindInsideIt()
        {
            SheetEditor e = Editor();
            Assert.That(e.ReadOnly, Is.True, "the check works read-only, like the box review");
            List<PhotoChip> found = new()
            {
                new() { X = 0, Y = 0, Width = 50, Height = 120, Code = "1A" },
                new() { X = 100, Y = 0, Width = 50, Height = 120, Code = "3A" },
            };
            Assert.That(e.StorePhotoChips(0, found), Is.EqualTo(2));
            e.SetPhotoChip(0, 0, new PhotoChip { Type = "74157" }, ReviewState.Accepted);
            e.SetPhotoChip(0, 1, new PhotoChip(), ReviewState.Rejected);
            // a reader stores the print; the verdict and the confirmed type stay
            e.SetPhotoChip(0, 0, new PhotoChip { Print = "F 74157PC", PrintBy = "a reader, sure" }, null);
            PhotoChip first = e.Root.Photos![0].Chips![0];
            Assert.That((first.State, first.Type, first.Print), Is.EqualTo((ReviewState.Accepted, "74157", "F 74157PC")));

            // the finder runs again: one find is almost the accepted chip, one is new
            List<PhotoChip> again = new()
            {
                new() { X = 2, Y = 3, Width = 48, Height = 118, Code = "1A" },
                new() { X = 300, Y = 0, Width = 50, Height = 120, Code = "8A" },
            };
            Assert.That(e.StorePhotoChips(0, again), Is.EqualTo(1));
            List<PhotoChip> chips = e.Root.Photos[0].Chips!;
            Assert.That(chips, Has.Count.EqualTo(3), "the accepted 1A, the rejected 3A, the new 8A");
            Assert.That(chips[2].Code, Is.EqualTo("8A"));
            Assert.That(chips[2].State, Is.EqualTo(ReviewState.NotChecked));

            // a chip the finder missed, drawn by hand; an empty text removes a value
            e.SetPhotoChip(0, 3, new PhotoChip { X = 400, Y = 10, Width = 40, Height = 100, Code = "10A" }, null);
            Assert.That(chips[3].State, Is.EqualTo(ReviewState.Added));
            e.SetPhotoChip(0, 0, new PhotoChip { Print = "" }, null);
            Assert.That(chips[0].Print, Is.Null);
            Assert.Throws<SheetEditException>(() => e.SetPhotoChip(0, 9, new PhotoChip(), null));

            // through the file and back
            Netlist back = NetlistReader.Parse(NetlistReader.ToJson(e.Root));
            Assert.That(back.Photos![0].Chips, Has.Count.EqualTo(4));
            Assert.That(back.Photos[0].Chips![1].State, Is.EqualTo(ReviewState.Rejected));
            Assert.That(back.Photos[0].Chips![0].Type, Is.EqualTo("74157"));

            // each change is one undo step (undo itself asks for edit mode, as everywhere)
            e.ReadOnly = false;
            e.Undo();
            Assert.That(e.Root.Photos![0].Chips![0].Print, Is.EqualTo("F 74157PC"));
        }
    }
}
