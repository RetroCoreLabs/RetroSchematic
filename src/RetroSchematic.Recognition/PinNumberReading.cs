//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// What the pin-number reader saw at one wire end on a box: the digits written beside the
    /// wire, as chances for every digit, so that a caller can ask how well any number fits.
    /// </summary>
    public sealed class PinNumberReading
    {
        // the chance of each digit 0..9 for each piece, pieces left to right
        private readonly float[] chances;

        // from the pin-number network: the chance of each whole number, number n at index n - 1;
        // null when the digits were read one by one
        private readonly float[]? numbers;

        /// <summary>
        /// Creates a reading.
        /// </summary>
        /// <param name="wire">
        /// The wire, an index into <see cref="WireFinding.Wires"/>.
        /// </param>
        /// <param name="end">
        /// The end, an index into the wire's <see cref="WireGroup.Ends"/>.
        /// </param>
        /// <param name="digits">
        /// The number of digit pieces found (0 when no ink was found).
        /// </param>
        /// <param name="chances">
        /// Ten chances per piece, pieces left to right.
        /// </param>
        public PinNumberReading(int wire, int end, int digits, float[] chances)
        {
            Wire = wire;
            End = end;
            Digits = digits;
            this.chances = chances;
        }

        /// <summary>
        /// Creates a reading made by the pin-number network, which reads the number as a whole.
        /// </summary>
        /// <param name="wire">
        /// The wire, an index into <see cref="WireFinding.Wires"/>.
        /// </param>
        /// <param name="end">
        /// The end, an index into the wire's <see cref="WireGroup.Ends"/>.
        /// </param>
        /// <param name="numbers">
        /// The chance of each number; the chance of number n is at index n - 1.
        /// </param>
        public PinNumberReading(int wire, int end, float[] numbers)
        {
            ArgumentNullException.ThrowIfNull(numbers);
            Wire = wire;
            End = end;
            chances = Array.Empty<float>();
            this.numbers = numbers;
            int best = 0;
            for (int i = 1; i < numbers.Length; i++)
            {
                if (numbers[i] > numbers[best])
                    best = i;
            }
            Best = best + 1;
            Digits = Best >= 10 ? 2 : 1;
        }

        /// <summary>
        /// The wire, an index into <see cref="WireFinding.Wires"/>.
        /// </summary>
        public int Wire { get; }

        /// <summary>
        /// The end, an index into the wire's <see cref="WireGroup.Ends"/>.
        /// </summary>
        public int End { get; }

        /// <summary>
        /// The number of digit pieces found beside the wire end; 0 when no ink was found. For a
        /// reading by the pin-number network, the count of digits of its best number.
        /// </summary>
        public int Digits { get; }

        // the best number of a reading by the pin-number network; 0 when the digits were read one by one
        private int Best { get; }

        /// <summary>
        /// The digits as the reader would read them with nothing else known; empty when no ink.
        /// </summary>
        public string Text
        {
            get
            {
                if (numbers != null)
                    return Best.ToString(System.Globalization.CultureInfo.InvariantCulture);
                Span<char> text = stackalloc char[Digits];
                for (int d = 0; d < Digits; d++)
                {
                    int best = 0;
                    for (int c = 1; c < 10; c++)
                    {
                        if (chances[(d * 10) + c] > chances[(d * 10) + best])
                            best = c;
                    }
                    text[d] = (char)('0' + best);
                }
                return new string(text);
            }
        }

        /// <summary>
        /// How well a number fits the ink: the chances of its digits multiplied. Zero when the
        /// number has another count of digits than the ink has pieces. For a reading by the
        /// pin-number network, the network's chance of that number.
        /// </summary>
        /// <param name="number">
        /// The number, 0 or higher.
        /// </param>
        /// <returns>
        /// The chance, 0..1.
        /// </returns>
        public double Chance(int number)
        {
            if (numbers != null)
                return number >= 1 && number <= numbers.Length ? numbers[number - 1] : 0;
            if (Digits == 0 || number < 0)
                return 0;
            Span<int> ds = stackalloc int[10];
            int n = 0;
            int rest = number;
            do
            {
                ds[n++] = rest % 10;
                rest /= 10;
            }
            while (rest > 0 && n < 10);
            if (n != Digits)
                return 0;
            double p = 1;
            for (int d = 0; d < n; d++)
                p *= chances[(d * 10) + ds[n - 1 - d]];
            return p;
        }
    }
}
