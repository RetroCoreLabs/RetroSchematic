//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A chip formula turned into a flat list of steps that reads the chip's value slots, so the
    /// simulator works it out with no allocation: the values go on a small stack made with
    /// stackalloc. Values are 0, 1 and 2 (X). Internal steps of the chip file are put in place
    /// where they are named.
    /// </summary>
    internal sealed class SimProgram
    {
        // step codes; the slot number or the child count is kept above the low 8 bits
        private const int OpSlot = 0;
        private const int OpZero = 1;
        private const int OpOne = 2;
        private const int OpUnknown = 3;
        private const int OpNot = 4;
        private const int OpAnd = 5;
        private const int OpOr = 6;
        private const int OpXor = 7;

        private readonly int[] _ops;

        private SimProgram(int[] ops, int depth, List<int> slotsRead)
        {
            _ops = ops;
            Depth = depth;
            SlotsRead = slotsRead.ToArray();
        }

        /// <summary>
        /// The deepest the value stack gets.
        /// </summary>
        public int Depth { get; }

        /// <summary>
        /// Every slot the program reads.
        /// </summary>
        public int[] SlotsRead { get; }

        /// <summary>
        /// Turns a formula into steps.
        /// </summary>
        /// <param name="node">
        /// The formula's expression.
        /// </param>
        /// <param name="slots">
        /// The slot of each pin key and stored bit name.
        /// </param>
        /// <param name="internals">
        /// The chip's internal steps by name; they are put in place.
        /// </param>
        /// <param name="unknownNames">
        /// Names that always read X (analog conditions, memory bits), with why.
        /// </param>
        /// <param name="whyUnknown">
        /// Gets each reason for an X name the program reads.
        /// </param>
        /// <returns>
        /// The program.
        /// </returns>
        public static SimProgram Compile(FormulaNode node, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals,
            Dictionary<string, string> unknownNames, List<string> whyUnknown)
        {
            List<int> ops = new();
            List<int> read = new();
            int depth = 0;
            int max = 0;
            Emit(node, slots, internals, unknownNames, whyUnknown, ops, read, ref depth, ref max, 0);
            return new SimProgram(ops.ToArray(), max, read);
        }

        /// <summary>
        /// Works the program out.
        /// </summary>
        /// <param name="slots">
        /// The chip's value slots, 0, 1 or 2 (X).
        /// </param>
        /// <returns>
        /// 0, 1 or 2 (X).
        /// </returns>
        public byte Run(ReadOnlySpan<byte> slots)
        {
            Span<byte> stack = Depth <= 64 ? stackalloc byte[64] : new byte[Depth];
            int sp = 0;
            for (int i = 0; i < _ops.Length; i++)
            {
                int op = _ops[i] & 0xFF;
                int arg = _ops[i] >> 8;
                switch (op)
                {
                    case OpSlot:
                        stack[sp++] = slots[arg];
                        break;
                    case OpZero:
                        stack[sp++] = 0;
                        break;
                    case OpOne:
                        stack[sp++] = 1;
                        break;
                    case OpUnknown:
                        stack[sp++] = 2;
                        break;
                    case OpNot:
                        stack[sp - 1] = stack[sp - 1] == 2 ? (byte)2 : (byte)(1 - stack[sp - 1]);
                        break;
                    case OpAnd:
                    {
                        byte a = 1;
                        for (int k = 0; k < arg; k++)
                        {
                            byte c = stack[--sp];
                            a = a == 0 || c == 0 ? (byte)0 : a == 1 && c == 1 ? (byte)1 : (byte)2;
                        }
                        stack[sp++] = a;
                        break;
                    }
                    case OpOr:
                    {
                        byte a = 0;
                        for (int k = 0; k < arg; k++)
                        {
                            byte c = stack[--sp];
                            a = a == 1 || c == 1 ? (byte)1 : a == 0 && c == 0 ? (byte)0 : (byte)2;
                        }
                        stack[sp++] = a;
                        break;
                    }
                    case OpXor:
                    {
                        byte a = 0;
                        for (int k = 0; k < arg; k++)
                        {
                            byte c = stack[--sp];
                            a = a == 2 || c == 2 ? (byte)2 : (byte)(a ^ c);
                        }
                        stack[sp++] = a;
                        break;
                    }
                    default:
                        throw new InvalidOperationException("Program step " + op + " is not known.");
                }
            }
            return stack[0];
        }

        private static void Emit(FormulaNode node, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals,
            Dictionary<string, string> unknownNames, List<string> whyUnknown, List<int> ops, List<int> read, ref int depth, ref int max, int nest)
        {
            if (nest > 64)
                throw new InvalidOperationException("The internal steps read each other in a loop.");
            switch (node.Kind)
            {
                case FormulaKind.Pin:
                    if (internals.TryGetValue(node.Pin, out FormulaNode? step))
                    {
                        Emit(step, slots, internals, unknownNames, whyUnknown, ops, read, ref depth, ref max, nest + 1);
                        return;
                    }
                    if (slots.TryGetValue(node.Pin, out int slot))
                    {
                        ops.Add(OpSlot | (slot << 8));
                        if (!read.Contains(slot))
                            read.Add(slot);
                    }
                    else
                    {
                        // an analog condition or a memory bit: not known, and the reason is kept
                        ops.Add(OpUnknown);
                        string why = unknownNames.TryGetValue(node.Pin, out string? w) ? w : node.Pin + " has no value in the simulator";
                        if (!whyUnknown.Contains(why))
                            whyUnknown.Add(why);
                    }
                    Push(ref depth, ref max);
                    return;
                case FormulaKind.Constant:
                    ops.Add(node.Value ? OpOne : OpZero);
                    Push(ref depth, ref max);
                    return;
                case FormulaKind.Not:
                    Emit(node.Children[0], slots, internals, unknownNames, whyUnknown, ops, read, ref depth, ref max, nest);
                    ops.Add(OpNot);
                    return;
                case FormulaKind.And:
                case FormulaKind.Or:
                case FormulaKind.Xor:
                    for (int i = 0; i < node.Children.Count; i++)
                        Emit(node.Children[i], slots, internals, unknownNames, whyUnknown, ops, read, ref depth, ref max, nest);
                    int code = node.Kind == FormulaKind.And ? OpAnd : node.Kind == FormulaKind.Or ? OpOr : OpXor;
                    ops.Add(code | (node.Children.Count << 8));
                    depth -= node.Children.Count - 1;
                    return;
                default:
                    // a new kind must be taught here, never worked out as some other kind
                    throw new InvalidOperationException("Formula step kind " + node.Kind + " cannot be compiled.");
            }
        }

        private static void Push(ref int depth, ref int max)
        {
            depth++;
            if (depth > max)
                max = depth;
        }
    }
}
