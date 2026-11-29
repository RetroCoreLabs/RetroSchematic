//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Text;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Each block's own drawing from the last whole-card plane, kept so the next plane lays out
    /// again only the blocks that changed (<see cref="CardPlane.Build(Netlist, SymbolStyle, LayoutOptions, ISet{string}, CardPlaneCache)"/>).
    /// </summary>
    /// <remarks>
    /// A drawing is used again only when everything its layout reads is the same as when it was
    /// made: the block itself (parts, gates, signals, layout, instances) and the blocks it holds
    /// instances of, written out as file text, the sheet header, the symbol style and the layout
    /// options. So a move in one block lays out that block alone; a change of a setting lays out
    /// every block. Measured on card 3207 (2026-11-29): laying out the six blocks is 0.43-0.51 s
    /// of the 0.50-0.58 s a plane takes; the wires between the frames are routed again every time.
    /// </remarks>
    public sealed class CardPlaneCache
    {
        private readonly Dictionary<string, Entry> _byBlock = new(StringComparer.Ordinal);

        /// <summary>
        /// How many block drawings the last plane laid out afresh (the others were kept).
        /// </summary>
        public int LastLaidOut { get; private set; }

        /// <summary>
        /// Drops every kept drawing.
        /// </summary>
        public void Clear() => _byBlock.Clear();

        /// <summary>
        /// A block's drawing: the kept one when nothing it reads has changed, else a new layout,
        /// which is then kept.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="block">
        /// The block.
        /// </param>
        /// <param name="style">
        /// The symbol style.
        /// </param>
        /// <param name="options">
        /// The layout options for the block (no pages).
        /// </param>
        /// <returns>
        /// The block's drawing.
        /// </returns>
        internal SchematicDrawing Get(Netlist root, BlockDefinition block, SymbolStyle style, LayoutOptions options)
        {
            string key = KeyOf(root, block, style, options);
            if (_byBlock.TryGetValue(block.Name, out Entry? e) && e.Key == key && ReferenceEquals(e.Catalog, options.Catalog))
                return e.Drawing;
            SchematicDrawing d = SheetLayout.Build(Hierarchy.ViewOf(root, block), style, options);
            // the key is taken again after the layout: making the view gives a block with no
            // instance list an empty one, which changes its file text
            _byBlock[block.Name] = new Entry(KeyOf(root, block, style, options), options.Catalog, d);
            LastLaidOut++;
            return d;
        }

        /// <summary>
        /// Starts a new plane: the count of fresh layouts goes back to 0.
        /// </summary>
        internal void BeginPlane() => LastLaidOut = 0;

        // everything a block's layout reads, as one text
        private static string KeyOf(Netlist root, BlockDefinition block, SymbolStyle style, LayoutOptions options)
        {
            StringBuilder sb = new();
            sb.Append(style).Append('|').Append(options.ShowPinNumbers).Append('|').Append(options.ShowBoardPositions).Append('|')
                .Append(options.ShowPortArrows).Append('|').Append(options.ShowSupplyPorts).Append('|').Append(options.ShowBuses).Append('|').Append(options.LineScale).Append('|')
                .Append(options.NameStyle).Append('|').Append(root.Format).Append('|').Append(root.FormatVersion).Append('\n');
            sb.Append(NetlistReader.ToJson(root.Sheet)).Append('\n');
            sb.Append(NetlistReader.ToJson(block)).Append('\n');
            // the blocks it holds instances of: their ports shape the instance boxes
            List<BlockInstance>? inside = block.Instances;
            for (int i = 0; inside != null && i < inside.Count; i++)
            {
                BlockDefinition? b = Hierarchy.FindBlock(root, inside[i].Block);
                if (b != null)
                    sb.Append(NetlistReader.ToJson(b)).Append('\n');
            }
            return sb.ToString();
        }

        private sealed class Entry
        {
            public Entry(string key, ChipCatalog? catalog, SchematicDrawing drawing)
            {
                Key = key;
                Catalog = catalog;
                Drawing = drawing;
            }

            public string Key { get; }

            public ChipCatalog? Catalog { get; }

            public SchematicDrawing Drawing { get; }
        }
    }
}
