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
