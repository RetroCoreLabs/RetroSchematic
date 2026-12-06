//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The window's named commands (UI style guide section 13): every menu item and button carries one, and the MCP
    /// server runs the same code a click does.
    /// </summary>
    [TestFixture]
    public class UiCommandTests
    {
        private static readonly string Sheet = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        /// <summary>
        /// Every menu item with an action and every tool button carries a named command, and the names follow
        /// <c>ui.thing.verb</c>.
        /// </summary>
        [AvaloniaTest]
        public void EveryMenuItemAndToolButton_CarriesANamedCommand()
        {
            MainWindow w = new();
            w.Show();
            Assert.That(w.Commands.Count, Is.GreaterThan(100));
            // a Dictionary cannot be indexed: foreach is the only way through it
            foreach (KeyValuePair<string, UiCommand> pair in w.Commands)
                Assert.That(pair.Key, Does.Match(@"^ui\.[a-z0-9-]+(\.[a-z0-9-]+)+$"), pair.Key);

            Assert.That(w.FindControl<MenuItem>("UndoItem")!.Command, Is.SameAs(w.Commands["ui.edit.undo"]));
            Assert.That(w.FindControl<Button>("TbUndo")!.Command, Is.SameAs(w.Commands["ui.edit.undo"]),
                "the menu item and the button share one command");
            for (int g = 0; g < w.ToolRow.Groups.Count; g++)
            {
                for (int i = 0; i < w.ToolRow.Groups[g].Items.Count; i++)
                {
                    if (w.ToolRow.Groups[g].Items[i] is Button b)
                        Assert.That(b.Command, Is.InstanceOf<UiCommand>(), b.Name + " has no named command");
                }
            }
            w.Close();
        }

        /// <summary>
        /// Running a command by name does what the menu item does, a switch button run by name is turned over as
        /// a click turns it, and an unknown or switched-off command says why.
        /// </summary>
        [AvaloniaTest]
        public void RunByName_DoesWhatTheClickDoes()
        {
            MainWindow w = new();
            w.Show();
            Assert.That(w.RunCommand("ui.no.such"), Does.Contain("No command"));
            Assert.That(w.RunCommand("ui.file.save-sheet"), Does.Contain("cannot be used now"), "nothing open: Save is off");

            w.OpenSheet(Sheet);
            Assert.That(w.RunCommand("ui.view.original-page"), Is.Null);
            Assert.That(w.FindControl<ToggleButton>("TbViewOriginal")!.IsChecked, Is.True, "the Original view is shown");
            // a tick box whose handler reads its own tick: run by name it is ticked first, as a click ticks it
            Assert.That(w.OriginalPickedByHand, Is.False);
            Assert.That(w.RunCommand("ui.page.page-by-hand"), Is.Null);
            Assert.That(w.OriginalPickedByHand, Is.True, "run by name, Pick by hand must be ticked as a click ticks it");
            Assert.That(w.RunCommand("ui.view.drawing"), Is.Null);
            Assert.That(w.FindControl<ToggleButton>("TbViewDrawing")!.IsChecked, Is.True);

            // the Trace tool exists only as a button: run by name it is turned on, as a click turns it on
            Assert.That(w.RunCommand("ui.tool.trace"), Is.Null);
            Assert.That(w.FindControl<ToggleButton>("TbTrace")!.IsChecked, Is.True);
            Assert.That(w.RunCommand("ui.tool.select"), Is.Null);
            Assert.That(w.FindControl<ToggleButton>("TbTrace")!.IsChecked, Is.False);

            // the same through the MCP server's way in
            WindowReply list = w.Answer(WindowTopics.UiCommands, "");
            Assert.That(list.Text, Does.Contain("ui.view.drawing: View > Drawing"));
            WindowReply ran = w.Answer(WindowTopics.UiRun, "ui.view.original-page");
            Assert.That(ran.Kind, Is.Not.EqualTo(WindowReplyKind.Error), ran.Text);
            Assert.That(w.FindControl<ToggleButton>("TbViewOriginal")!.IsChecked, Is.True);
            w.Close();
        }

        /// <summary>
        /// A tool window's button is a named command of the main window: listed and refused while the window is
        /// shut, run while it is open, refused again once it closes.
        /// </summary>
        [AvaloniaTest]
        public void ToolWindowCommand_RunsOnlyWhileItsWindowIsOpen()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet);
            Assert.That(w.Answer(WindowTopics.UiCommands, "").Text, Does.Contain("ui.signal-plot.fit (window not open)"));
            Assert.That(w.RunCommand("ui.signal-plot.fit"), Does.Contain("not open").And.Contain("ui.sim.plot"));

            SignalPlotWindow plot = w.OpenSignalPlot();
            Assert.That(w.Commands["ui.signal-plot.fit"].ControlCount, Is.EqualTo(1));
            Assert.That(w.RunCommand("ui.signal-plot.fit"), Is.Null);
            Assert.That(w.RunCommand("ui.signal-plot.fit now"), Does.Contain("takes no value"));
            plot.Close();
            Assert.That(w.Commands["ui.signal-plot.fit"].ControlCount, Is.EqualTo(0), "closing takes the button off");
            Assert.That(w.RunCommand("ui.signal-plot.fit"), Does.Contain("not open"));
            w.Close();
        }

        /// <summary>
        /// A dialog's buttons are named commands while it is open; commands that take a value run the control that
        /// carries the value, or a fixed handler for the right-click menu, and say which values there are.
        /// </summary>
        [AvaloniaTest]
        public void DialogAndValueCommands_RunTheSameCodeAsTheClick()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet);
            w.SetEditMode(true);
            w.Session!.TogglePick("part:13A");
            w.Session.TogglePick("part:15A");
            MakeBlockWindow dialog = w.OpenMakeBlockDialog()!;
            Assert.That(w.RunCommand("ui.make-block.ok"), Is.Null);
            Assert.That(dialog.Created, Is.Null, "no name: the dialog refuses, as the click does");
            dialog.FindControl<TextBox>("NameBox")!.Text = "modem";
            dialog.PortNames[0].Text = "FIRST";
            Assert.That(w.RunCommand("ui.make-block.ok"), Is.Null);
            Assert.That(dialog.Created, Is.Not.Null);
            Assert.That(w.Commands["ui.make-block.ok"].ControlCount, Is.EqualTo(0), "the dialog closed and let go");

            Assert.That(w.RunCommand("ui.block.open"), Does.Contain("needs a value"));
            Assert.That(w.RunCommand("ui.block.open " + dialog.Created), Is.Null);
            Assert.That(w.Session.Editor.LevelPath.Count, Is.EqualTo(1), "inside the instance");
            string top = w.Session.LevelNames()[0];
            Assert.That(w.RunCommand("ui.block.level nowhere"), Does.Contain("has no nowhere now").And.Contain(top));
            Assert.That(w.RunCommand("ui.block.level " + top), Is.Null);
            Assert.That(w.Session.Editor.LevelPath.Count, Is.EqualTo(0), "back at the top, as the level button does");
            Assert.That(w.RunCommand("ui.block.port-edge " + dialog.Created + " FIRST middle"), Does.Contain("left, right, top or bottom"));
            w.Close();
        }
    }
}
