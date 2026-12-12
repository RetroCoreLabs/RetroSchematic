//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using NUnit.Framework;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The trained photo chip finder: the window uses it only when its model file is there.
    /// </summary>
    [TestFixture]
    public sealed class PhotoChipNetTests
    {
        [Test]
        public void TheModel_IsFoundByItsFileName_AndAFolderWithoutItSaysNo()
        {
            string dir = Path.Combine(Path.GetTempPath(), "photochipnet-" + System.Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            try
            {
                Assert.That(PhotoChipNet.IsIn(dir), Is.False);
                File.WriteAllBytes(Path.Combine(dir, PhotoChipNet.ModelFile), new byte[] { 0 });
                Assert.That(PhotoChipNet.IsIn(dir), Is.True);
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }
    }
}
