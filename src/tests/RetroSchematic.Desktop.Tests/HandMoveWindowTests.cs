//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using Avalonia.Media.Imaging;
using Avalonia.Platform;
using NUnit.Framework;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// Sliding a piece of wire in the window: while dragging, the canvas draws an outline of
    /// where the wire goes; on release the signal's path is kept as drawn.
    /// </summary>
    [TestFixture]
    public class HandMoveWindowTests
    {
        private static readonly string Demo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "demo", "demo-gates.rsc");
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        [AvaloniaTest]
        public void DraggingAPieceOfWire_DrawsAnOutline_ThenKeepsThePath()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            w.SetEditMode(true);
            Controls.SchematicCanvas canvas = w.FindControl<Controls.SchematicCanvas>("Canvas")!;
            // a still trace, so the clock does not change the frame between captures
            canvas.TracePulse = false;
            EditTool tool = canvas.Tool!;
            SheetSession s = w.Session!;
            string key = "";
            for (int i = 0; i < s.Netlist.Nets.Count; i++)
            {
                if (s.Netlist.Nets[i].Name == "CLK")
                    key = SheetLayout.NetKey(s.Netlist.Nets[i]);
            }
            List<List<DrawPoint>> branches = s.Drawing.WireBranches[key];
            // an upright piece in the middle of a branch
            DrawPoint a = default, c = default;
            bool found = false;
            for (int b = 0; b < branches.Count && !found; b++)
            {
                for (int i = 1; i + 2 < branches[b].Count && !found; i++)
                {
                    if (branches[b][i].X == branches[b][i + 1].X)
                    {
                        a = branches[b][i];
                        c = branches[b][i + 1];
                        found = true;
                    }
                }
            }
            Assert.That(found, Is.True);
            double x = a.X, y = (a.Y + c.Y) / 2;

            tool.PointerDown(x, y);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveWire));
            // the press lights the signal; the frame before the pointer moves is the base
            canvas.InvalidateVisual();
            byte[] still = Frame(w);
            tool.PointerMove(x + (3 * SheetLayout.UnitsPerMm), y);
            canvas.InvalidateVisual();
            byte[] dragging = Frame(w);
            int changed = 0;
            for (int i = 0; i < still.Length && i < dragging.Length; i++)
            {
                if (still[i] != dragging[i])
                    changed++;
            }
            Assert.That(changed, Is.GreaterThan(0), "the outline of the dragged wire is drawn");

            tool.PointerUp(x + (3 * SheetLayout.UnitsPerMm), y);
            Assert.That(s.Editor.WirePathOf("CLK"), Is.Not.Null, tool.Message);
            w.Close();
        }

        [AvaloniaTest]
        public void OnTheWholeCardView_DraggingAFrameByItsHeader_DrawsAnOutline_StoresThePlace_AndUndoes()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.SetEditMode(true);
            w.ShowView(MainWindow.ViewCard);
            SheetSession s = w.Session!;
            Assert.That(s.Editor.ReadOnly, Is.True, "the plane stays read-only");
            Controls.SchematicCanvas canvas = w.FindControl<Controls.SchematicCanvas>("Canvas")!;
            canvas.TracePulse = false;
            EditTool tool = canvas.Tool!;
            string block = s.CardBlocks()[0];
            PartFrame f = s.Drawing.InstanceFrames[block];

            tool.PointerDown(f.X + 30, f.Y + 8);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveBlockFrame));
            canvas.InvalidateVisual();
            byte[] still = Frame(w);
            tool.PointerMove(f.X + 30 + (40 * SheetLayout.UnitsPerMm), f.Y + 8);
            canvas.InvalidateVisual();
            byte[] dragging = Frame(w);
            int changed = 0;
            for (int i = 0; i < still.Length && i < dragging.Length; i++)
            {
                if (still[i] != dragging[i])
                    changed++;
            }
            Assert.That(changed, Is.GreaterThan(0), "the outline of the dragged frame is drawn");
            tool.PointerUp(f.X + 30 + (40 * SheetLayout.UnitsPerMm), f.Y + 8);
            Assert.That(s.Editor.FindBlockOffset(block), Is.Not.Null, tool.Message);
            Assert.That(s.Drawing.InstanceFrames[block].X, Is.EqualTo(s.Editor.FindBlockOffset(block)!.X * SheetLayout.UnitsPerMm));

            // edit mode switched off on the plane: no more moves; back on, and undo works
            w.SetEditMode(false);
            Assert.That(s.Editor.MovesAllowed, Is.False);
            w.SetEditMode(true);
            tool.Undo();
            Assert.That(s.Editor.FindBlockOffset(block), Is.Null, tool.Message);
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(s.Editor.ReadOnly, Is.False, "edit mode is back in full off the plane");
            w.Close();
        }

        private static unsafe byte[] Frame(Avalonia.Controls.Window w)
        {
            WriteableBitmap? frame = w.CaptureRenderedFrame() as WriteableBitmap;
            Assert.That(frame, Is.Not.Null, "no frame captured");
            using (frame)
            {
                using ILockedFramebuffer fb = frame!.Lock();
                byte[] bytes = new byte[fb.RowBytes * fb.Size.Height];
                System.Runtime.InteropServices.Marshal.Copy(fb.Address, bytes, 0, bytes.Length);
                return bytes;
            }
        }
    }
}
