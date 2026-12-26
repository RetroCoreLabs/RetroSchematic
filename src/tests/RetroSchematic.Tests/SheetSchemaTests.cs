//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;
using System.Text.Json.Serialization;
using Json.Schema;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Every sheet file in the repository (sheets/, .rsc and .rsx) against the JSON schema of its
    /// own format version (schema/nd-netlist-N.schema.json). A failure is a real defect in the
    /// file or in the schema.
    /// </summary>
    [TestFixture]
    public class SheetSchemaTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");
        private static readonly string Schemas = Path.Combine(TestContext.CurrentContext.TestDirectory, "schema");

        [Test]
        public void EverySheetFile_PassesTheSchemaOfItsVersion()
        {
            List<string> files = new(Directory.GetFiles(Sheets, "*.rsc", SearchOption.AllDirectories));
            files.AddRange(Directory.GetFiles(Sheets, "*.rsx", SearchOption.AllDirectories));
            Assert.That(files.Count, Is.GreaterThanOrEqualTo(3), "2A50, 3207 and the demo sheet");
            Dictionary<int, JsonSchema> byVersion = new();
            int[] versions = new int[4];
            StringBuilder problems = new();
            for (int i = 0; i < files.Count; i++)
            {
                JsonNode? doc = JsonNode.Parse(SheetFile.ReadText(files[i]));
                int version = doc?["formatVersion"]?.GetValue<int>() ?? 1;
                Assert.That(version, Is.InRange(1, 3), files[i]);
                versions[version]++;
                if (!byVersion.TryGetValue(version, out JsonSchema? schema))
                {
                    schema = JsonSchema.FromText(File.ReadAllText(Path.Combine(Schemas, "nd-netlist-" + version + ".schema.json")));
                    byVersion[version] = schema;
                }
                EvaluationResults result = schema.Evaluate(doc, new EvaluationOptions { OutputFormat = OutputFormat.List });
                if (!result.IsValid)
                    problems.Append(Path.GetFileName(files[i])).Append(" (version ").Append(version).Append("):\n").Append(Errors(result));
            }
            Assert.That(problems.ToString(), Is.Empty);
            Assert.That(versions[1], Is.GreaterThan(0), "a version 1 file is checked too (the demo sheet)");
            Assert.That(versions[3], Is.GreaterThan(0));
        }

        [Test]
        public void EverySchema_KnowsEveryFieldOfAReviewBox([Values(1, 2, 3)] int version)
        {
            // Twice a field was added to ReviewBox and not to the schemas (readBy, then checkedBy),
            // and nothing failed until the first card carried it. The class is the list to hold the
            // schema to; the reader writes its names in camel case (NetlistReader).
            JsonNode schema = JsonNode.Parse(File.ReadAllText(Path.Combine(Schemas, "nd-netlist-" + version + ".schema.json")))!;
            JsonObject known = schema["properties"]!["reviewBoxes"]!["items"]!["properties"]!.AsObject();
            List<string> missing = new();
            foreach (PropertyInfo field in typeof(ReviewBox).GetProperties())
            {
                string name = JsonNamingPolicy.CamelCase.ConvertName(field.Name);
                if (!field.IsDefined(typeof(JsonIgnoreAttribute)) && !known.ContainsKey(name))
                    missing.Add(name);
            }
            Assert.That(missing, Is.Empty);
        }

        [Test]
        public void TheCheck_FindsABrokenFile()
        {
            // the check is real: a part without its reference fails the version 3 schema
            string text = SheetFile.ReadText(Path.Combine(Sheets, "nord-10", "1050-sync-modem-buffer.rsc"));
            JsonNode doc = JsonNode.Parse(text)!;
            doc["parts"]![0]!.AsObject().Remove("ref");
            JsonSchema schema = JsonSchema.FromText(File.ReadAllText(Path.Combine(Schemas, "nd-netlist-3.schema.json")));
            Assert.That(schema.Evaluate(doc).IsValid, Is.False);
        }

        // where and why, one line per failing place
        private static string Errors(EvaluationResults result)
        {
            StringBuilder sb = new();
            IReadOnlyList<EvaluationResults> details = result.Details;
            for (int i = 0; i < details.Count; i++)
            {
                if (details[i].Errors == null)
                    continue;
                // a dictionary has no index, so foreach walks it
                foreach (KeyValuePair<string, string> e in details[i].Errors!)
                    sb.Append("  ").Append(details[i].InstanceLocation).Append(": ").Append(e.Key).Append(": ").Append(e.Value).Append('\n');
            }
            return sb.ToString();
        }
    }
}
