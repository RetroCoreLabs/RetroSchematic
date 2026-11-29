//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One thing that happens at a set time: a driver takes a new value, or a one-shot pulse ends.
    /// </summary>
    internal struct SimEvent
    {
        /// <summary>
        /// When, in picoseconds from the start.
        /// </summary>
        public long Time;

        /// <summary>
        /// Order of scheduling, so two events at the same time keep their order.
        /// </summary>
        public long Seq;

        /// <summary>
        /// 0: a driver change; 1: a one-shot pulse ends.
        /// </summary>
        public int Kind;

        /// <summary>
        /// The driver (kind 0) or the chip (kind 1).
        /// </summary>
        public int Index;

        /// <summary>
        /// The stored bit of the chip (kind 1).
        /// </summary>
        public int Bit;

        /// <summary>
        /// The new value (kind 0).
        /// </summary>
        public byte Value;

        /// <summary>
        /// The schedule number; an event whose number is no longer the latest was replaced.
        /// </summary>
        public int Gen;
    }

    /// <summary>
    /// The events still to come, earliest first: a binary heap in one array that only grows
    /// (doubling), so a running simulation does not allocate.
    /// </summary>
    internal sealed class SimEventQueue
    {
        private SimEvent[] _heap = new SimEvent[256];
        private int _count;
        private long _seq;

        /// <summary>
        /// How many events are waiting.
        /// </summary>
        public int Count => _count;

        /// <summary>
        /// The time of the earliest event; only valid when <see cref="Count"/> is not 0.
        /// </summary>
        public long NextTime => _heap[0].Time;

        /// <summary>
        /// Drops every event.
        /// </summary>
        public void Clear()
        {
            _count = 0;
            _seq = 0;
        }

        /// <summary>
        /// Adds an event.
        /// </summary>
        /// <param name="e">
        /// The event; its order number is set here.
        /// </param>
        public void Push(SimEvent e)
        {
            e.Seq = _seq++;
            if (_count == _heap.Length)
                Array.Resize(ref _heap, _heap.Length * 2);
            int i = _count++;
            _heap[i] = e;
            while (i > 0)
            {
                int parent = (i - 1) / 2;
                if (!Before(_heap[i], _heap[parent]))
                    break;
                (_heap[i], _heap[parent]) = (_heap[parent], _heap[i]);
                i = parent;
            }
        }

        /// <summary>
        /// Takes the earliest event out.
        /// </summary>
        /// <returns>
        /// The event.
        /// </returns>
        public SimEvent Pop()
        {
            SimEvent top = _heap[0];
            _heap[0] = _heap[--_count];
            int i = 0;
            while (true)
            {
                int l = (2 * i) + 1;
                int r = l + 1;
                int m = i;
                if (l < _count && Before(_heap[l], _heap[m]))
                    m = l;
                if (r < _count && Before(_heap[r], _heap[m]))
                    m = r;
                if (m == i)
                    break;
                (_heap[i], _heap[m]) = (_heap[m], _heap[i]);
                i = m;
            }
            return top;
        }

        private static bool Before(in SimEvent a, in SimEvent b) => a.Time < b.Time || (a.Time == b.Time && a.Seq < b.Seq);
    }
}
