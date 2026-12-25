//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// What the signal-name reader saw at one open end of a wire: the name written there and
    /// the level mark after it.
    /// </summary>
    /// <param name="Wire">
    /// Index of the wire in the finding's list.
    /// </param>
    /// <param name="End">
    /// Index of the end in the wire's list of ends.
    /// </param>
    /// <param name="Text">
    /// The letters and digits of the name, left to right, each the most likely one.
    /// </param>
    /// <param name="Level">
    /// The level mark after the name: <c>0</c> or <c>1</c> for the small digit, a space when none was read.
    /// </param>
    /// <param name="Sure">
    /// The chance of the least sure letter of the name, 0 to 1.
    /// </param>
    public readonly record struct SignalNameReading(int Wire, int End, string Text, char Level, double Sure);
}
