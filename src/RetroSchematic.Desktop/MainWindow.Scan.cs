//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Interactivity;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// View > Show the scan behind the drawing: the original page of the drawing shown, faded,
    /// under the drawing to compare. Where it goes is the library's answer
    /// (<see cref="ScanUnderlay.Fit"/>); the status bar says how it is lined up.
    /// </summary>
    public partial class MainWindow
    {
        // the decoded scan shown under the drawing, and which source page it is (-1: none)
        private Bitmap? _scan;
        private int _scanSource = -1;

        /// <summary>
        /// True while the scan is shown behind the drawing.
        /// </summary>
        public bool ScanBehind => ScanBehindItem.IsChecked;

        /// <summary>
        /// Turns the scan behind the drawing on or off. On a sheet without an original page it
        /// stays off and the status bar says why.
        /// </summary>
        /// <param name="on">
        /// True to show it.
        /// </param>
        public void SetScanBehind(bool on)
        {
            ScanBehindItem.IsChecked = on;
            ShowScanBehind(true);
        }

        private void OnToggleScanBehind(object? sender, RoutedEventArgs e) => ShowScanBehind(true);

        // draws (or takes away) the scan under the drawing for the page shown now; called when
        // the switch changes, the sheet changes and the drawing is laid out again. The status bar
        // is told only when asked, or when another page is loaded.
        private void ShowScanBehind(bool tell)
        {
            ScanBehindItem.IsEnabled = _session != null;
            if (_session == null || !ScanBehindItem.IsChecked)
            {
                DropScan();
                return;
            }
            Netlist n = _session.Editor.Root;
            int source = (_session.CurrentPage?.Source ?? 1) - 1;
            if (n.Sources == null || n.Sources.Count == 0)
            {
                DropScan();
                ScanBehindItem.IsChecked = false;
                StatusText.Text = "This sheet has no original page to show behind the drawing (File > Board info... adds one).";
                return;
            }
            if (source < 0 || source >= n.Sources.Count)
                source = 0;
            if (_scan == null || _scanSource != source)
            {
                tell = true;
                DropScan();
                string? problem = null;
                byte[]? bytes = PictureOf(n.Sources[source], ref problem);
                if (bytes == null)
                {
                    ScanBehindItem.IsChecked = false;
                    StatusText.Text = problem ?? "The original page cannot be read.";
                    return;
                }
                using (MemoryStream m = new(bytes))
                    _scan = new Bitmap(m);
                _scanSource = source;
            }
            PartFrame box = ScanUnderlay.Fit(_session.Drawing, _scan.PixelSize.Width, _scan.PixelSize.Height);
            Canvas.SetUnderlay(_scan, box);
            if (tell)
                StatusText.Text = "Page " + (source + 1).ToString(System.Globalization.CultureInfo.InvariantCulture) + " behind the drawing. " + ScanUnderlay.Note;
        }

        private void DropScan()
        {
            Canvas.SetUnderlay(null, default);
            _scan?.Dispose();
            _scan = null;
            _scanSource = -1;
        }
    }
}
