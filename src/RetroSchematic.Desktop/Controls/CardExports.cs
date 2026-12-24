//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The exports of a card as text files, with the words for the status line: the drawing as
    /// SVG, KiCad (a netlist and a schematic), Logisim, and Verilog for a simulator or an FPGA.
    /// The same exports as the command line's and the MCP tools'. One copy for the desktop
    /// window, which writes the files where the user says, and the web page, which hands them
    /// to the browser as downloads.
    /// </summary>
    public static class CardExports
    {
        /// <summary>
        /// The file name an export is offered under: the card's id and the extension of the
        /// export's first file (an SVG also says which symbols it is drawn with).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="kind">
        /// The export.
        /// </param>
        /// <returns>
        /// The name, such as <c>1050.net</c>.
        /// </returns>
        public static string SuggestedName(SheetSession session, CardExportKind kind)
        {
            string id = session.Netlist.Sheet.Id;
            return kind switch
            {
                CardExportKind.Svg => id + (session.Style == SymbolStyle.NorskData ? "-nd" : "-modern") + ".svg",
                CardExportKind.KiCad => id + ".net",
                CardExportKind.Logisim => id + ".circ",
                _ => id + ".v",
            };
        }

        /// <summary>
        /// Makes an export's files.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="kind">
        /// The export.
        /// </param>
        /// <param name="schematicName">
        /// For KiCad: the name the schematic carries inside (its file name without extension).
        /// </param>
        /// <param name="summary">
        /// What to add after the file name on the status line (": 12 parts, 40 signals"; empty
        /// for an SVG), or, when the export is refused, the whole line with the reasons.
        /// </param>
        /// <returns>
        /// The files, the main one first (KiCad: the netlist, then the schematic); empty when
        /// the export is refused.
        /// </returns>
        public static List<CardExportFile> Make(SheetSession session, CardExportKind kind, string schematicName, out string summary)
        {
            List<CardExportFile> files = new();
            summary = "";
            if (kind == CardExportKind.Svg)
            {
                files.Add(new CardExportFile(".svg", SvgRenderer.Write(session.Drawing, DrawingColours.Current())));
                return files;
            }
            try
            {
                if (kind == CardExportKind.KiCad)
                {
                    ExportDesign design = ExportDesign.Build(session.Editor.Root, session.Editor.Catalog);
                    files.Add(new CardExportFile(".net", KiCadExport.Netlist(design)));
                    files.Add(new CardExportFile(".kicad_sch", KiCadExport.Schematic(design, schematicName)));
                    summary = ": " + design.Parts.Count + " parts, " + design.Nets.Count + " signals";
                }
                else if (kind == CardExportKind.Logisim)
                {
                    ExportDesign design = ExportDesign.Build(session.Editor.Root, session.Editor.Catalog);
                    LogisimResult result = LogisimExport.Write(design);
                    files.Add(new CardExportFile(".circ", result.Text));
                    summary = ": " + result.Mapped.Count + " TTL library parts, " + result.Built.Count + " subcircuits built from chip files, " + result.Subcircuits.Count + " empty subcircuits";
                }
                else
                {
                    VerilogForm form = kind == CardExportKind.VerilogFpga ? VerilogForm.Synthesis : VerilogForm.Simulation;
                    VerilogResult result = VerilogExport.Write(session.Editor.Root, session.Editor.Catalog, form);
                    files.Add(new CardExportFile(".v", result.Text));
                    summary = ": " + result.Stubs.Count + " chip types or parts not fully modelled, " + result.Warnings.Count + " warnings"
                        + (form == VerilogForm.Synthesis ? ", " + result.Inputs.Count + " extra inputs of the top module" : "");
                }
            }
            catch (ExportException ex)
            {
                files.Clear();
                summary = "Not exported (" + ex.Lines.Count + "): " + string.Join("; ", ex.Lines);
            }
            return files;
        }
    }
}
