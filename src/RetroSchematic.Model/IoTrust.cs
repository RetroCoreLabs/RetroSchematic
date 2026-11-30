//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// The trust order of the I/O confidence marks (docs/CARD-LIBRARY.md, "Trust order").
    /// </summary>
    /// <remarks>
    /// <para>
    /// The enum order of <see cref="IoConfidence"/> is not the trust order: <c>unknown</c> was
    /// written before <c>emulator-only</c>, and both stay where they are so old files and code
    /// keep their meaning. This class gives the order to use when two marks are compared.
    /// </para>
    /// <para>
    /// From most trusted down: proven (ND manual or card drawing), inferred (SINTRAN source or
    /// worked out), emulator-only (RetroCore or nd100x code), unsourced (a value with no source,
    /// such as nd100-definitions specs/io-devices.json), unknown (no value at all).
    /// </para>
    /// </remarks>
    public static class IoTrust
    {
        /// <summary>
        /// Returns how much a confidence mark is trusted: a higher number is trusted more.
        /// </summary>
        /// <param name="confidence">The mark.</param>
        /// <returns>4 for proven, 3 inferred, 2 emulator-only, 1 unsourced, 0 unknown.</returns>
        public static int Rank(IoConfidence confidence)
        {
            switch (confidence)
            {
                case IoConfidence.Proven:
                    return 4;
                case IoConfidence.Inferred:
                    return 3;
                case IoConfidence.EmulatorOnly:
                    return 2;
                case IoConfidence.Unsourced:
                    return 1;
                default:
                    return 0;
            }
        }
    }
}
