//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Training rounds from the checked review boxes (docs/manual-verify.md): exports the boxes,
    /// starts <c>tools/recognition/scripts/reviewround.py</c> in the background, reads how a
    /// round is going, and puts a round's detector in use when the owner says so.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The work folder holds the exported pages (<c>data/train</c>, <c>data/heldout</c>) and one
    /// folder per round (<c>rounds/R001</c> ...: round.json, log.txt, status.json, result.json,
    /// the new <c>det-R001.onnx</c>). It is not in the repository. The held-out set and the
    /// record of rounds (<c>models/README.md</c>) are.
    /// </para>
    /// </remarks>
    public sealed class ReviewTraining
    {
        /// <summary>
        /// The training steps of a round when none are given (batches of 8 page crops).
        /// </summary>
        public const int DefaultIterations = 2000;

        /// <summary>
        /// Creates the training for a repository's <c>src</c> folder and a work folder.
        /// </summary>
        /// <param name="srcFolder">
        /// The repository's <c>src</c> folder (it holds <c>sheets</c>, <c>models</c> and <c>tools</c>).
        /// </param>
        /// <param name="workFolder">
        /// The work folder, or null for <see cref="DefaultWorkFolder"/>.
        /// </param>
        public ReviewTraining(string srcFolder, string? workFolder = null)
        {
            SrcFolder = Path.GetFullPath(srcFolder);
            WorkFolder = Path.GetFullPath(workFolder ?? DefaultWorkFolder);
        }

        /// <summary>
        /// Gets the work folder used when none is given: the <c>RETROSCHEMATIC_REVIEW_WORK</c>
        /// setting of the environment, else <c>RetroSchematic\review-training</c> in the user's
        /// local application data folder.
        /// </summary>
        public static string DefaultWorkFolder
            => Environment.GetEnvironmentVariable("RETROSCHEMATIC_REVIEW_WORK") is { Length: > 0 } w ? w : Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "RetroSchematic", "review-training");

        /// <summary>
        /// Gets the repository's <c>src</c> folder.
        /// </summary>
        public string SrcFolder { get; }

        /// <summary>
        /// Gets the work folder.
        /// </summary>
        public string WorkFolder { get; }

        /// <summary>
        /// Gets the Python of the program's own training environment, kept in the user's local
        /// application data so that no other Python program is touched.
        /// </summary>
        public static string OwnPython => Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "RetroSchematic", "training-env", "Scripts", "python.exe");

        /// <summary>
        /// Gets or sets the Python program: the <c>RETROSCHEMATIC_PYTHON</c> setting of the
        /// environment, else the program's own <c>training-env</c> (<see cref="OwnPython"/>) when it
        /// is there, else <c>python</c> on the PATH.
        /// </summary>
        public string Python { get; set; } = Environment.GetEnvironmentVariable("RETROSCHEMATIC_PYTHON") is { Length: > 0 } p ? p : File.Exists(OwnPython) ? OwnPython : "python";

        /// <summary>
        /// Gets the library folder (<c>src/sheets</c>).
        /// </summary>
        public string LibraryFolder => Path.Combine(SrcFolder, "sheets");

        /// <summary>
        /// Gets the held-out set file.
        /// </summary>
        public string HeldOutFile => Path.Combine(SrcFolder, "tools", "recognition", "data", "review-heldout.json");

        /// <summary>
        /// Gets the hand-drawn page detector the app uses.
        /// </summary>
        public string ModelInUse => Path.Combine(SrcFolder, "models", "det-L3.onnx");

        /// <summary>
        /// Gets the record of the models.
        /// </summary>
        public string Readme => Path.Combine(SrcFolder, "models", "README.md");

        /// <summary>
        /// Gets the round script.
        /// </summary>
        public string Script => Path.Combine(SrcFolder, "tools", "recognition", "scripts", "reviewround.py");

        /// <summary>
        /// Gets the folder of the training pages.
        /// </summary>
        public string TrainFolder => Path.Combine(WorkFolder, "data", "train");

        /// <summary>
        /// Gets the folder of the held-out pages.
        /// </summary>
        public string HeldOutFolder => Path.Combine(WorkFolder, "data", "heldout");

        /// <summary>
        /// Writes the checked boxes of every card as training and held-out pages.
        /// </summary>
        /// <param name="cards">
        /// The cards (<see cref="ReviewProgress.Scan"/>).
        /// </param>
        /// <param name="personOnly">
        /// True leaves out the boxes a person did not check (<see cref="ReviewExport.Run"/>).
        /// </param>
        /// <returns>
        /// What was written.
        /// </returns>
        public ReviewExportResult Export(List<ReviewCardCount> cards, bool personOnly = false)
            => ReviewExport.Run(cards, ReviewHeldOut.Load(HeldOutFile), TrainFolder, HeldOutFolder, personOnly);

        /// <summary>
        /// The round still running, or null. A round runs while its status is not done or failed
        /// and its Python process is alive.
        /// </summary>
        /// <returns>
        /// The round name, or null.
        /// </returns>
        public string? Running()
        {
            List<string> rounds = Rounds();
            for (int i = 0; i < rounds.Count; i++)
            {
                if (IsRunning(rounds[i]))
                    return rounds[i];
            }
            return null;
        }

        /// <summary>
        /// Starts a training round in the background on the pages last exported.
        /// </summary>
        /// <param name="iterations">
        /// The training steps.
        /// </param>
        /// <param name="processId">
        /// Gets the Python process number.
        /// </param>
        /// <returns>
        /// The round name (<c>R001</c> ...).
        /// </returns>
        /// <exception cref="InvalidOperationException">
        /// A round is still running, or Python could not be started.
        /// </exception>
        public string Start(int iterations, out int processId)
        {
            if (iterations < 1)
                throw new ArgumentOutOfRangeException(nameof(iterations), "A round needs at least one training step.");
            string? running = Running();
            if (running != null)
                throw new InvalidOperationException("Round " + running + " is still running; wait for it (review_training_status) before starting another.");
            if (!File.Exists(Script))
                throw new InvalidOperationException("The round script is not there: " + Script);
            List<string> rounds = Rounds();
            int number = 1;
            if (rounds.Count > 0)
                number = int.Parse(rounds[^1].AsSpan(1), NumberStyles.Integer, CultureInfo.InvariantCulture) + 1;
            string name = "R" + number.ToString("000", CultureInfo.InvariantCulture);
            string dir = RoundFolder(name);
            Directory.CreateDirectory(dir);
            Dictionary<string, object> cfg = new()
            {
                ["round"] = name,
                ["dir"] = dir,
                ["train"] = TrainFolder,
                ["heldout"] = HeldOutFolder,
                ["old"] = ModelInUse,
                ["iters"] = iterations,
                ["readme"] = Readme,
            };
            string cfgFile = Path.Combine(dir, "round.json");
            File.WriteAllText(cfgFile, JsonSerializer.Serialize(cfg, ReviewJsonContext.Default.DictionaryStringObject));
            ProcessStartInfo psi = new(Python)
            {
                UseShellExecute = false,
                CreateNoWindow = true,
                WorkingDirectory = dir,
            };
            psi.ArgumentList.Add("-I");
            psi.ArgumentList.Add(Script);
            psi.ArgumentList.Add(cfgFile);
            Process? p;
            try
            {
                p = Process.Start(psi);
            }
            catch (Win32Exception e)
            {
                throw new InvalidOperationException("Python (" + Python + ") could not be started: " + e.Message + ". Install Python 3.11 with torch, opencv-python-headless, onnx and onnxruntime, or set RETROSCHEMATIC_PYTHON to the python program.", e);
            }
            if (p == null)
                throw new InvalidOperationException("Python (" + Python + ") did not start.");
            processId = p.Id;
            File.WriteAllText(Path.Combine(dir, "pid.txt"), processId.ToString(CultureInfo.InvariantCulture));
            p.Dispose();
            return name;
        }

        /// <summary>
        /// How a round is going, or how it ended: its stage, the last lines of its log, and when
        /// it is done the old and the new detector's numbers on the held-out pages.
        /// </summary>
        /// <param name="round">
        /// The round name, or null for the last round.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public string Status(string? round)
        {
            List<string> rounds = Rounds();
            if (rounds.Count == 0)
                return "No training round has been started yet (work folder " + WorkFolder + ").\n";
            string name = string.IsNullOrWhiteSpace(round) ? rounds[^1] : round.Trim().ToUpperInvariant();
            string dir = RoundFolder(name);
            if (!Directory.Exists(dir))
                throw new ArgumentException("There is no round " + name + ". Rounds: " + string.Join(", ", rounds) + ".", nameof(round));
            StringBuilder sb = new();
            sb.Append("round ").Append(name).Append(" (folder ").Append(dir).Append(")\n");
            string status = Path.Combine(dir, "status.json"), result = Path.Combine(dir, "result.json");
            if (File.Exists(status))
            {
                using JsonDocument s = JsonDocument.Parse(File.ReadAllText(status));
                sb.Append("stage: ").Append(s.RootElement.GetProperty("stage").GetString()).Append(" (since ").Append(s.RootElement.GetProperty("time").GetString()).Append(")\n");
            }
            else
            {
                sb.Append("stage: not begun yet\n");
            }
            bool running = IsRunning(name);
            sb.Append("python process: ").Append(running ? "running" : "not running").Append('\n');
            if (File.Exists(result))
            {
                sb.Append(ResultText(File.ReadAllText(result)));
            }
            else if (!running)
            {
                sb.Append("The round stopped without a result: the Python process is gone and result.json was never written. Read log.txt.\n");
            }
            string log = Path.Combine(dir, "log.txt");
            if (File.Exists(log))
            {
                string[] lines = ReadShared(log).Split('\n');
                int from = Math.Max(0, lines.Length - 12);
                sb.Append("last lines of ").Append(log).Append(":\n");
                for (int i = from; i < lines.Length; i++)
                {
                    if (lines[i].Trim().Length > 0)
                        sb.Append("  ").Append(lines[i].TrimEnd()).Append('\n');
                }
            }
            return sb.ToString();
        }

        /// <summary>
        /// Puts a finished round's detector in use: the detector in use now is kept as
        /// <c>models/det-L3-before-R001.onnx</c>, the round's is copied over <c>models/det-L3.onnx</c>,
        /// and the round's line in <c>models/README.md</c> says it is in use. Only on the owner's word.
        /// </summary>
        /// <param name="round">
        /// The round name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        /// <exception cref="InvalidOperationException">
        /// The round did not finish with a model.
        /// </exception>
        public string UseModel(string round)
        {
            string name = round.Trim().ToUpperInvariant();
            string dir = RoundFolder(name);
            string model = Path.Combine(dir, "det-" + name + ".onnx");
            string result = Path.Combine(dir, "result.json");
            if (!File.Exists(result) || !File.Exists(model))
                throw new InvalidOperationException("Round " + name + " has no finished model (" + model + ").");
            using (JsonDocument r = JsonDocument.Parse(File.ReadAllText(result)))
            {
                if (!r.RootElement.GetProperty("ok").GetBoolean())
                    throw new InvalidOperationException("Round " + name + " failed; its model is not used.");
            }
            string kept = Path.Combine(SrcFolder, "models", "det-L3-before-" + name + ".onnx");
            File.Copy(ModelInUse, kept, false);
            File.Copy(model, ModelInUse, true);
            string note = "";
            if (File.Exists(Readme))
            {
                string text = File.ReadAllText(Readme);
                string head = "| " + name + " |";
                int at = text.IndexOf(head, StringComparison.Ordinal);
                if (at >= 0)
                {
                    int end = text.IndexOf('\n', at);
                    end = end < 0 ? text.Length : end;
                    string line = text.Substring(at, end - at).Replace("candidate, not in use", "in use as det-L3.onnx since " + DateTime.Now.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture) + " (the one before kept as det-L3-before-" + name + ".onnx)");
                    text = text.Substring(0, at) + line + text.Substring(end);
                    File.WriteAllText(Readme, text);
                }
                else
                {
                    note = " The round has no line in models/README.md to mark.";
                }
            }
            return "Round " + name + "'s detector is now models/det-L3.onnx; the one before is kept as models/det-L3-before-" + name + ".onnx. Rebuild the window and the MCP server so they load it." + note;
        }

        /// <summary>
        /// The round names in the work folder, oldest first.
        /// </summary>
        /// <returns>
        /// The names.
        /// </returns>
        public List<string> Rounds()
        {
            List<string> names = new();
            string root = Path.Combine(WorkFolder, "rounds");
            if (!Directory.Exists(root))
                return names;
            string[] dirs = Directory.GetDirectories(root);
            for (int i = 0; i < dirs.Length; i++)
            {
                string n = Path.GetFileName(dirs[i]);
                if (n.Length == 4 && n[0] == 'R' && char.IsDigit(n[1]) && char.IsDigit(n[2]) && char.IsDigit(n[3]))
                    names.Add(n);
            }
            names.Sort(StringComparer.Ordinal);
            return names;
        }

        /// <summary>
        /// A round's result as text: the old and new numbers on the held-out pages.
        /// </summary>
        /// <param name="json">
        /// The text of result.json.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string ResultText(string json)
        {
            using JsonDocument d = JsonDocument.Parse(json);
            JsonElement r = d.RootElement;
            StringBuilder sb = new();
            if (!r.GetProperty("ok").GetBoolean())
                return "FAILED: " + r.GetProperty("why").GetString() + "\n";
            sb.Append(CultureInfo.InvariantCulture, $"finished: {r.GetProperty("trainPages").GetInt32()} training page(s), {r.GetProperty("iters").GetInt32()} steps; new detector {r.GetProperty("model").GetString()} (not in use until you say so: review_use_model)\n");
            if (r.TryGetProperty("note", out JsonElement note))
                sb.Append("no measurement: ").Append(note.GetString()).Append('\n');
            Side(sb, r, "old", "old detector (in use)");
            Side(sb, r, "new", "new detector");
            return sb.ToString();
        }

        private static void Side(StringBuilder sb, JsonElement r, string side, string what)
        {
            if (!r.TryGetProperty(side, out JsonElement s))
                return;
            sb.Append(what).Append(" on ").Append(s.GetProperty("pages").GetInt32()).Append(" held-out page(s):\n");
            JsonElement classes = s.GetProperty("classes");
            string[] names = { "chip", "gate" };
            for (int i = 0; i < names.Length; i++)
            {
                if (!classes.TryGetProperty(names[i], out JsonElement c))
                    continue;
                sb.Append(CultureInfo.InvariantCulture,
                    $"  {names[i]}: found {c.GetProperty("found").GetInt32()} of {c.GetProperty("truth").GetInt32()}, {c.GetProperty("extra").GetInt32()} extra; precision {c.GetProperty("precision").GetDouble():0.000}, recall {c.GetProperty("recall").GetDouble():0.000}, F1 {c.GetProperty("f1").GetDouble():0.000}");
                if (c.TryGetProperty("kind_right", out JsonElement kr))
                    sb.Append(CultureInfo.InvariantCulture, $"; gate kind right {kr.GetInt32()}");
                sb.Append('\n');
            }
        }

        // a log the Python process still writes: read without locking it
        private static string ReadShared(string file)
        {
            using FileStream fs = new(file, FileMode.Open, FileAccess.Read, FileShare.ReadWrite);
            using StreamReader rd = new(fs);
            return rd.ReadToEnd();
        }

        private string RoundFolder(string name) => Path.Combine(WorkFolder, "rounds", name);

        private bool IsRunning(string name)
        {
            string dir = RoundFolder(name);
            if (File.Exists(Path.Combine(dir, "result.json")))
                return false;
            string pidFile = Path.Combine(dir, "pid.txt");
            if (!File.Exists(pidFile) || !int.TryParse(File.ReadAllText(pidFile).Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, out int pid))
                return false;
            try
            {
                using Process p = Process.GetProcessById(pid);
                // a number used again by another program is not the round
                return !p.HasExited && p.ProcessName.StartsWith("python", StringComparison.OrdinalIgnoreCase);
            }
            catch (ArgumentException)
            {
                // no process with that number: the round is not running
                return false;
            }
        }
    }
}
