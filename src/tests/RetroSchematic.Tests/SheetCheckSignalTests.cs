//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The signal check of <see cref="SheetCheck"/> (<see cref="SheetCheckResult.Signals"/>): a line inside a
    /// block that leaves the block through a port can be driven or pulled up from outside, on another page
    /// of the card, so it is not reported as having no driver or no pull-up.
    /// </summary>
    [TestFixture]
    public class SheetCheckSignalTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");

        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        /// <summary>
        /// On the 3207 card (one block per drawing page) no signal report names a net that a port of its
        /// block carries.
        /// </summary>
        /// <remarks>
        /// Before 2026-12-08 the check judged each block alone and reported FINISH, LADL and the other lines
        /// that come in from another page as "inputs and nothing that drives the line".
        /// </remarks>
        [Test]
        public void ALineThatLeavesItsBlock_IsNotReportedAsUndriven()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", "3207-scsi-floppy.rsc"));
            SheetCheckResult r = SheetCheck.Run(n, new ChipCatalog(Catalog));
            List<string> wrong = new();
            int portNets = 0;
            for (int b = 0; n.Blocks != null && b < n.Blocks.Count; b++)
            {
                BlockDefinition block = n.Blocks[b];
                for (int p = 0; p < block.Ports.Count; p++)
                {
                    for (int s = 0; s < block.Ports[p].Signals.Count; s++)
                    {
                        portNets++;
                        string head = "block " + block.Name + ": signal " + block.Ports[p].Signals[s].Net + ": ";
                        for (int i = 0; i < r.Signals.Count; i++)
                        {
                            if (r.Signals[i].StartsWith(head, StringComparison.Ordinal))
                                wrong.Add(r.Signals[i]);
                        }
                    }
                }
            }
            Assert.That(portNets, Is.GreaterThan(0), "the 3207 blocks have ports");
            Assert.That(wrong, Is.Empty);
        }
    }
}
