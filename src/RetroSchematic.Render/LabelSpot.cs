//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Render
{
    /// <summary>
    /// One drawn name label at a pin: the signal it names, where it starts (the end of the line
    /// from the pin) and the box the diamond and the name take, in drawing units.
    /// </summary>
    public readonly struct LabelSpot
    {
        /// <summary>
        /// The signal's key, such as BD15_0.
        /// </summary>
        public readonly string Net;

        /// <summary>
        /// Where the label starts.
        /// </summary>
        public readonly DrawPoint Start;

        /// <summary>
        /// The box the label takes.
        /// </summary>
        public readonly PartFrame Box;

        /// <summary>
        /// Makes a label spot.
        /// </summary>
        /// <param name="net">
        /// The signal's key.
        /// </param>
        /// <param name="start">
        /// Where the label starts.
        /// </param>
        /// <param name="box">
        /// The box it takes.
        /// </param>
        public LabelSpot(string net, DrawPoint start, PartFrame box)
        {
            Net = net;
            Start = start;
            Box = box;
        }
    }
}
