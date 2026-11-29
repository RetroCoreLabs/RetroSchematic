//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using Avalonia.Interactivity;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// View > Layout: one ticked item per named layout; picking one shows its places.
    /// </summary>
    [TestFixture]
    public class LayoutMenuTests
    {
        private static readonly string Demo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "demo", "demo-gates.rsc");

        private static double? GateX(Netlist n)
        {
            for (int i = 0; i < n.Gates.Count; i++)
            {
                if (n.Gates[i].Id == "1A/1")
                    return n.Gates[i].Position?.X;
            }
            return null;
        }

        private static List<MenuItem> LayoutItems(MainWindow w)
        {
            List<MenuItem> items = new();
            System.Collections.IEnumerable? source = w.FindControl<MenuItem>("LayoutMenu")!.ItemsSource;
            Assert.That(source, Is.Not.Null);
            // the menu's items are a plain list made by the window
            List<object> list = (List<object>)source!;
            for (int i = 0; i < list.Count; i++)
            {
                if (list[i] is MenuItem mi && mi.Tag is string)
                    items.Add(mi);
            }
            return items;
        }

        [AvaloniaTest]
        public void TheLayoutMenu_ListsTheLayouts_AndPickingOneShowsIt()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Demo);
            Assert.That(w.FindControl<MenuItem>("LayoutMenu")!.IsEnabled, Is.True);
            List<MenuItem> items = LayoutItems(w);
            Assert.That(items.Count, Is.EqualTo(1));
            Assert.That(items[0].Header, Is.EqualTo("main"));
            Assert.That(items[0].IsChecked, Is.True);
            double? asRead = GateX(w.Session!.Editor.Root);

            // works read-only too: a layout is drawing only
            w.AddLayout("auto");
            items = LayoutItems(w);
            Assert.That(items.Count, Is.EqualTo(2));
            Assert.That(items[1].IsChecked, Is.True);
            Assert.That(GateX(w.Session!.Editor.Root), Is.Null, "the new layout has every place drawn automatically");

            items[0].RaiseEvent(new RoutedEventArgs(MenuItem.ClickEvent));
            Assert.That(w.Session!.Editor.ShownLayout, Is.EqualTo("main"));
            Assert.That(GateX(w.Session!.Editor.Root), Is.EqualTo(asRead));
            Assert.That(LayoutItems(w)[0].IsChecked, Is.True);

            w.DeleteLayout();
            Assert.That(LayoutItems(w).Count, Is.EqualTo(1));
            Assert.That(w.Session!.Editor.ShownLayout, Is.EqualTo("auto"));
        }
    }
}
