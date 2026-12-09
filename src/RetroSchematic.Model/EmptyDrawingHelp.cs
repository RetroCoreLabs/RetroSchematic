using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The text the Drawing tab shows while a card has nothing to draw: what has been read so far and
    /// what still has to be done before any symbol appears.
    /// </summary>
    /// <remarks>
    /// The readings of a new card live first on the boxes of the original pages (chip and gate boxes with
    /// a position code and type, pin number boxes). Nothing is drawn until a box is accepted as a part and
    /// its pins are connected; an empty Drawing tab with no word on it made the owner think the automatic
    /// readings were lost (card 3094, 2026-12-09).
    /// </remarks>
    public static class EmptyDrawingHelp
    {
        /// <summary>
        /// The help text for a card with nothing to draw, built from the card's own counts.
        /// </summary>
        /// <param name="n">
        /// The whole card (the top level, not a block's inside).
        /// </param>
        /// <returns>
        /// The text, or null when the card has a part, a block or a block instance to draw.
        /// </returns>
        public static string? Text(Netlist n)
        {
            if (n.Parts.Count > 0 || (n.Blocks != null && n.Blocks.Count > 0) || (n.Instances != null && n.Instances.Count > 0))
                return null;
            int chips = 0, withType = 0, asking = 0, pins = 0, pinsChecked = 0;
            for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Kind == ReviewBoxes.KindChip || b.Kind == ReviewBoxes.KindGate)
                {
                    if (b.State == ReviewState.Rejected)
                        continue;
                    chips++;
                    if (!string.IsNullOrEmpty(b.Code) && !string.IsNullOrEmpty(b.Type))
                        withType++;
                    if (!string.IsNullOrEmpty(b.Ask))
                        asking++;
                }
                else if (b.Kind == ReviewBoxes.KindPin)
                {
                    pins++;
                    if (b.State != ReviewState.NotChecked)
                        pinsChecked++;
                }
            }
            int sources = n.Sources?.Count ?? 0;
            StringBuilder sb = new();
            sb.Append("Nothing is drawn yet: this card has no parts.\n\n");
            if (sources == 0)
            {
                sb.Append("The card has no original pages either. Add the scanned pages (MCP add_source), ")
                  .Append("or place parts by hand in edit mode.");
                return sb.ToString();
            }
            sb.Append("Read so far, on the ").Append(Num(sources)).Append(sources == 1 ? " original page" : " original pages").Append(":\n");
            if (chips == 0 && pins == 0)
                sb.Append(" - nothing: no chip, gate or pin boxes have been marked.\n");
            else
            {
                sb.Append(" - ").Append(Num(chips)).Append(" chip and gate boxes, ").Append(Num(withType)).Append(" of them with a position code and chip type");
                if (asking > 0)
                    sb.Append(", ").Append(Num(asking)).Append(" waiting for a person to answer a question");
                sb.Append(".\n");
                sb.Append(" - ").Append(Num(pins)).Append(" pin number boxes, ").Append(Num(pinsChecked)).Append(" of them checked.\n");
            }
            sb.Append("\nWhat is needed before symbols appear here:\n");
            int step = 1;
            if (chips == 0)
                sb.Append(Num(step++)).Append(". Mark the chips: Original view, Analyse page (MCP analyse_page).\n");
            if (asking > 0)
                sb.Append(Num(step++)).Append(". Answer the open questions on the chip boxes (Original view, Check chip boxes).\n");
            sb.Append(Num(step++)).Append(". Make each chip a part: Original view, Analyse page, click a find, check its Code and Type, Accept (MCP accept_find).\n");
            sb.Append(Num(step++)).Append(". Connect the pins: Wire assist, click a wire end next to a part, pick the pin, Connect (MCP connect_pin_on_page).\n");
            sb.Append(Num(step)).Append(". Check the card (MCP check_sheet) until it reports no problems.");
            return sb.ToString();
        }

        private static string Num(int v) => v.ToString(CultureInfo.InvariantCulture);
    }
}
