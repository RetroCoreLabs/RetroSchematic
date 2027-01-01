//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Net.Http;
using System.Threading.Tasks;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// A card with no board photo in its files shows the photos it links in the ND PCB catalogue,
    /// fetched from the catalogue's web site (the setting catalogue.webAddress) when the PCB view is
    /// shown. The tests put their own fetch in place, so none of them touches the network.
    /// </summary>
    [TestFixture]
    public class LinkedPhotoTests
    {
        // card 3023 (part 322623) has no photo file; it links six photos, four with a place in the catalogue
        private static readonly string Card3023 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3023-n-100-megalink-interface.rsc");

        // a card with its photos in its own files
        private static readonly string Card1050 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        // a real picture for the stand-in fetch to hand back
        private static readonly string Picture = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer-files", "photos", "322049-component-side-I-old.jpg");

        [TearDown]
        public void TearDown() => ToolSettings.Current = new ToolSettings();

        [AvaloniaTest]
        public void TheLinkedPhotos_AreInTheModel_OnlyThoseWithAPlaceInTheCatalogue()
        {
            Netlist n = NetlistReader.ReadFile(Card3023);
            Assert.That(n.Photos, Is.Null.Or.Empty, "the card carries no photo file");
            List<CardPhotoLink> front = LinkedPhotos.Of(n, BoardSide.Component);
            Assert.That(front, Has.Count.EqualTo(2), "version B has no place in the catalogue and is left out");
            Assert.That(LinkedPhotos.Title(front[0]), Is.EqualTo("Component side, PCB version D"));
            Assert.That(LinkedPhotos.Address(front[1]), Is.EqualTo("https://ndlib.hackercorp.no/pcb/322623/322623-Component%20Side%20-%20PCB%20Version%20K.jpg"));
            Assert.That(LinkedPhotos.Of(n, BoardSide.Solder), Has.Count.EqualTo(2));
            Assert.Throws<System.ArgumentException>(() => LinkedPhotos.Address(n.Card!.PhotoLinks![0]));
        }

        [AvaloniaTest]
        public void APcbView_FetchesTheLinkedPhoto_WhenItIsShown_AndOnce()
        {
            byte[] picture = File.ReadAllBytes(Picture);
            List<string> asked = new();
            MainWindow w = new();
            w.FetchFromWeb = address =>
            {
                asked.Add(address);
                return Task.FromResult(picture);
            };
            w.Show();
            w.OpenSheet(Card3023);
            Assert.That(asked, Is.Empty, "opening a card fetches nothing");
            Assert.That(w.Front.Bitmap, Is.Null);
            Assert.That(w.Front.EmptyText, Does.Contain("https://ndlib.hackercorp.no/pcb/322623/"));

            w.ShowView(MainWindow.ViewFront);
            Assert.That(w.LinkedPhotoFetch.IsCompletedSuccessfully, Is.True);
            Assert.That(asked, Is.EqualTo(new[] { "https://ndlib.hackercorp.no/pcb/322623/322623-Component%20Side%20-%20PCB%20Version%20D.jpg" }));
            Assert.That(w.Front.Bitmap, Is.Not.Null, "the fetched photo is shown");

            // the picker lists the side's linked photos; the other one is fetched when picked
            Assert.That(w.PhotoChoice.ItemCount, Is.EqualTo(2));
            w.PickPhoto(BoardSide.Component, 1);
            Assert.That(asked, Has.Count.EqualTo(2));
            Assert.That(asked[1], Does.EndWith("PCB%20Version%20K.jpg"));
            Assert.That(w.Front.Bitmap, Is.Not.Null);
            w.PickPhoto(BoardSide.Component, 2);
            Assert.That(w.PhotoShown(BoardSide.Component), Is.EqualTo(1), "there is no third photo to pick");

            // back to the first, and the other views and back again: nothing is fetched twice
            w.PickPhoto(BoardSide.Component, 0);
            w.ShowView(MainWindow.ViewDrawing);
            w.ShowView(MainWindow.ViewFront);
            Assert.That(asked, Has.Count.EqualTo(2));

            w.ShowView(MainWindow.ViewBack);
            Assert.That(asked, Has.Count.EqualTo(3));
            Assert.That(asked[2], Does.Contain("Solder%20Side"));
            Assert.That(w.Back.Bitmap, Is.Not.Null);
            w.Close();
        }

        [AvaloniaTest]
        public void AFetchThatFails_IsSaidWithTheAddressAndTheSetting_AndNothingIsShown()
        {
            MainWindow w = new();
            w.FetchFromWeb = address => Task.FromException<byte[]>(new HttpRequestException("404 (Not Found)"));
            w.Show();
            w.OpenSheet(Card3023);
            w.ShowView(MainWindow.ViewFront);
            Assert.That(w.Front.Bitmap, Is.Null);
            Assert.That(w.Front.EmptyText, Does.Contain("could not be fetched from https://ndlib.hackercorp.no/pcb/322623/")
                .And.Contain("404 (Not Found)").And.Contain("catalogue.webAddress"));
            w.Close();
        }

        [AvaloniaTest]
        public void TheSitesAddress_ComesFromTheSettings()
        {
            List<string> asked = new();
            byte[] picture = File.ReadAllBytes(Picture);
            MainWindow w = new();
            // after the window is made: a new window reads the settings file
            ToolSettings moved = new();
            moved.SetText("catalogue.webAddress", "https://example.org/boards");
            ToolSettings.Current = moved;
            w.FetchFromWeb = address =>
            {
                asked.Add(address);
                return Task.FromResult(picture);
            };
            w.Show();
            w.OpenSheet(Card3023);
            w.ShowView(MainWindow.ViewFront);
            Assert.That(asked, Is.EqualTo(new[] { "https://example.org/boards/322623/322623-Component%20Side%20-%20PCB%20Version%20D.jpg" }));
            w.Close();
        }

        [AvaloniaTest]
        public void ACardWithItsPhotosInItsFiles_FetchesNothing()
        {
            List<string> asked = new();
            MainWindow w = new();
            w.FetchFromWeb = address =>
            {
                asked.Add(address);
                return Task.FromResult(System.Array.Empty<byte>());
            };
            w.Show();
            w.OpenSheet(Card1050);
            w.ShowView(MainWindow.ViewFront);
            w.ShowView(MainWindow.ViewBack);
            Assert.That(asked, Is.Empty);
            Assert.That(w.Front.Bitmap, Is.Not.Null, "its own photo, as before");
            w.Close();
        }
    }
}
