//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The board rows (A, B, C ...) on the PCB photos: shown by the grid, and measured by a person
    /// who drags the row lines into the gaps between the chip rows of the component-side photo.
    /// </summary>
    /// <remarks>
    /// Rows differ from board to board (catalog/boards/nord10-card.json, rowsNote), so they cannot
    /// come from the board type. Before this, rows could be set only by writing the card file by
    /// hand, and the grid showed column numbers alone on nine NORD-10 cards (Ronny, 2026-12-11).
    /// A card without rows shows starting lines marked "A?", "B?": an even split, never stored
    /// until a person drags a line; the first drag stores all rows at the places shown.
    /// </remarks>
    public partial class MainWindow
    {
        // the drags on the photos (corners, row lines, fingers, chip boxes) and the storing of the
        // rows are PhotoEdit's, the one copy the web page uses too; made at first use
        private PhotoEdit? _photoEdit;

        private PhotoEdit PhotoEdits => _photoEdit ??= new PhotoEdit(this);

        /// <summary>
        /// Gets the board rows the grid shows for the open card: the stored ones, or the starting
        /// lines when the card has none (see <see cref="RowsStored"/>).
        /// </summary>
        public List<GridRow> GridRows => PhotoEdits.Rows;

        /// <summary>
        /// Gets a value indicating whether the open card has its own board rows stored.
        /// </summary>
        public bool RowsStored => PhotoEdits.RowsStored;

        /// <summary>
        /// Gets what the row lines shown come from when the card has no rows stored: the suggestion from
        /// the drawing's chip codes, or the even split. Empty when rows are stored.
        /// </summary>
        public string RowsShownFrom { get; private set; } = "";

        /// <inheritdoc/>
        SheetSession? IPhotoEditHost.Session => _session;

        /// <inheritdoc/>
        BoardTemplate? IPhotoEditHost.Template => _pcbTemplate;

        /// <inheritdoc/>
        bool IPhotoEditHost.OutlineShown => TbBoardCorners.IsChecked == true;

        /// <inheritdoc/>
        bool IPhotoEditHost.GridShown => TbBoardGrid.IsChecked == true;

        /// <inheritdoc/>
        bool IPhotoEditHost.FingersShown => ShowEdgeFingers;

        /// <inheritdoc/>
        bool IPhotoEditHost.BoxesShown => ShowChipBoxes;

        /// <inheritdoc/>
        ConnectorInfo? IPhotoEditHost.FingerPins => _fingerPins;

        /// <summary>
        /// Stores the row lines shown as the card's rows (the suggestion from the drawing, after Ronny
        /// looked at it), as a drag does.
        /// </summary>
        public void AcceptRows() => PhotoEdits.AcceptRows();

        /// <summary>
        /// Moves one row line to a new place on the board and stores the rows, as a drag on the
        /// photo does (for MCP and tests).
        /// </summary>
        /// <param name="line">
        /// The line, 0 = the top of the first row, then the line under each row.
        /// </param>
        /// <param name="mm">
        /// The new place, mm from the board's top edge.
        /// </param>
        public void SetRowLine(int line, double mm) => PhotoEdits.SetRowLine(line, mm);

        /// <inheritdoc/>
        ImageView IPhotoEditHost.ViewOf(BoardSide side) => side == BoardSide.Component ? FrontView : BackView;

        /// <inheritdoc/>
        GridPoint[]? IPhotoEditHost.CornersOf(BoardSide side) => BoardCorners(side);

        /// <inheritdoc/>
        PhotoScale? IPhotoEditHost.ScaleOf(BoardSide side) => ScaleOf(side);

        /// <inheritdoc/>
        int IPhotoEditHost.PhotoIndexOf(BoardSide side)
        {
            if (_session == null)
                return -1;
            List<int> mine = PhotosOf(_session.Editor.Root, side);
            return mine.Count == 0 ? -1 : mine[Math.Clamp(PhotoShown(side), 0, mine.Count - 1)];
        }

        /// <inheritdoc/>
        List<PcbBox> IPhotoEditHost.BoxesOf(BoardSide side) => side == BoardSide.Component ? _frontBoxes : _backBoxes;

        /// <inheritdoc/>
        List<EdgeFinger> IPhotoEditHost.FingersOf(BoardSide side) => side == BoardSide.Component ? _frontFingers : _backFingers;

        /// <inheritdoc/>
        List<GridRow> IPhotoEditHost.RowsShown() => RowsOf(_session?.Editor.Root);

        /// <inheritdoc/>
        void IPhotoEditHost.PhotoRefresh(bool buttons)
        {
            RefreshPcb();
            if (buttons)
                ShowEditState();
        }

        /// <inheritdoc/>
        void IPhotoEditHost.PhotoSay(string text) => StatusText.Text = text;

        // the stored rows, or the starting lines: the board's letters split evenly below the
        // gold fingers (12 mm, as measured on 1002 and 1050)
        private List<GridRow> RowsOf(Netlist? n)
        {
            // the rule (stored rows, else rows suggested from the drawing's chip codes paired with the
            // chips of the shown component photo, else an even split) is in Controls/PhotoBoard.cs,
            // which the web page uses too
            BoardPhoto? front = null;
            if (n != null)
            {
                List<int> mine = PhotosOf(n, BoardSide.Component);
                if (mine.Count > 0)
                    front = n.Photos![mine[Math.Clamp(PhotoShown(BoardSide.Component), 0, mine.Count - 1)]];
            }
            List<GridRow> rows = PhotoBoard.Rows(n, _pcbTemplate, front, _frontCorners, _frontScale, out string from);
            // what the lines come from is kept only when the card has no rows of its own, as before
            if (from.Length > 0)
                RowsShownFrom = from;
            return rows;
        }

    }
}
