//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// A chip type named only by a candidate symbol (catalog/candidates, not approved) may be
    /// inferred on a sheet, never read: the sheet check reports each part and pin that is read.
    /// </summary>
    [TestFixture]
    public class CandidateSymbolTests
    {
        private static readonly string Sheet = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [Test]
        public void ThePartsOfACandidatesType_ThatAreRead_AreProblems()
        {
            string root = Path.Combine(Path.GetTempPath(), "retroschematic-candidates-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(Path.Combine(root, CandidateSymbols.FolderName));
            try
            {
                Netlist n = NetlistReader.ReadFile(Sheet);
                // with no candidate: no such problem
                SheetCheckResult before = SheetCheck.Run(n, new ChipCatalog(root));
                Assert.That(string.Join("\n", before.Problems), Does.Not.Contain("candidate"));

                // 7400 as a candidate (a test only: the 7400 is in the manual)
                File.WriteAllText(Path.Combine(root, CandidateSymbols.FolderName, "test-7400.json"), "{ \"chipType\": \"7400\" }");
                SheetCheckResult after = SheetCheck.Run(n, new ChipCatalog(root));
                int parts = 0;
                int pins = 0;
                for (int i = 0; i < after.Problems.Count; i++)
                {
                    if (after.Problems[i].Contains("whose symbol is a candidate", StringComparison.Ordinal))
                    {
                        if (after.Problems[i].Contains(" is read, but ", StringComparison.Ordinal))
                            pins++;
                        else
                            parts++;
                    }
                }
                int sevenFour = 0;
                for (int i = 0; i < n.Parts.Count; i++)
                {
                    if (n.Parts[i].Type == "7400" && n.Parts[i].Confidence == Confidence.Read)
                        sevenFour++;
                }
                Assert.That(sevenFour, Is.GreaterThan(0), "the sheet has read 7400s");
                Assert.That(parts, Is.EqualTo(sevenFour), string.Join("\n", after.Problems));
                Assert.That(pins, Is.GreaterThan(0), string.Join("\n", after.Problems));

                // a candidate file must name its chip type
                File.WriteAllText(Path.Combine(root, CandidateSymbols.FolderName, "bad.json"), "{ }");
                Assert.Throws<InvalidDataException>(() => CandidateSymbols.ChipTypes(root));
            }
            finally
            {
                Directory.Delete(root, true);
            }
        }
    }
}
