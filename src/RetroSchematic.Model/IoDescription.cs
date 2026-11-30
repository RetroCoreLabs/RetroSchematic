//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// How sure an I/O fact of a card is (docs/CARD-LIBRARY.md). Trust order: ND manuals and the
    /// card drawing, then the SINTRAN driver source, then emulator code.
    /// </summary>
    public enum IoConfidence
    {
        /// <summary>
        /// An ND manual or the card's own drawing says it.
        /// </summary>
        Proven,

        /// <summary>
        /// Worked out from a source that does not say it in so many words (a level read from a
        /// signal name, a value the SINTRAN driver uses with no manual found); the source says
        /// which.
        /// </summary>
        Inferred,

        /// <summary>
        /// No source found. Kept, never dropped.
        /// </summary>
        Unknown,

        /// <summary>
        /// Only emulator code (RetroCore, nd100x) or a note written for an emulator says it.
        /// </summary>
        EmulatorOnly,

        /// <summary>
        /// A value written down with no source at all, such as the owner's own device list
        /// (nd100-definitions specs/io-devices.json). Trusted below ND manuals, SINTRAN and
        /// emulator code (added 2026-11-30; see <see cref="IoTrust"/>).
        /// </summary>
        Unsourced,
    }

    /// <summary>
    /// Which way an IOX register or a bit is used.
    /// </summary>
    public enum IoAccess
    {
        /// <summary>
        /// The CPU reads it (IOX with an even offset on most ND cards, but the drawing decides).
        /// </summary>
        Read,

        /// <summary>
        /// The CPU writes it.
        /// </summary>
        Write,

        /// <summary>
        /// Both.
        /// </summary>
        ReadWrite,

        /// <summary>
        /// Not known.
        /// </summary>
        Unknown,
    }

    /// <summary>
    /// What a card is on the bus (docs/CARD-LIBRARY.md, "CPU cards are not devices").
    /// </summary>
    public enum CardRole
    {
        /// <summary>
        /// The CPU: it issues every IOX cycle and is the bus master. It has no IOX address of
        /// its own; devices built onto the board are listed apart.
        /// </summary>
        Cpu,

        /// <summary>
        /// A device: it answers IOX cycles at its own addresses.
        /// </summary>
        Device,

        /// <summary>
        /// A backplane (backwiring): it carries the bus between the card slots. It issues and
        /// answers no IOX cycle, so it has no addresses, registers, drives or cycles.
        /// </summary>
        Backplane,
    }

    /// <summary>
    /// The I/O description of a card (the optional "io" section): its IOX addresses, registers,
    /// bits, interrupt levels, ident codes and DMA use, each fact with its source and how sure
    /// it is. Sources that disagree are kept as a conflict, never settled in the file.
    /// </summary>
    public sealed class IoSection
    {
        /// <summary>
        /// What the card does on the bus, in a few words.
        /// </summary>
        public string? Summary { get; set; }

        /// <summary>
        /// What the card is on the bus: <c>cpu</c> issues IOX cycles, <c>device</c> answers
        /// them; null when not set. A CPU card has no <see cref="Addresses"/> or
        /// <see cref="Registers"/> of its own.
        /// </summary>
        public CardRole? Role { get; set; }

        /// <summary>
        /// For a CPU card: the bus signals it drives as the originator of bus cycles, from the
        /// bus signal catalogue.
        /// </summary>
        public List<IoDrive>? Drives { get; set; }

        /// <summary>
        /// For a CPU card: the bus cycles it starts (the catalogue's <c>cycles</c>, such as
        /// <c>iox read</c>).
        /// </summary>
        public List<IoCycle>? Cycles { get; set; }

        /// <summary>
        /// Devices that a source puts physically on this card (the console terminal and the
        /// real-time clock on a CPU card). They answer IOX like any device; the card itself
        /// does not.
        /// </summary>
        public List<IoBuiltIn>? BuiltIn { get; set; }

        /// <summary>
        /// The address ranges the card answers, one per setting (thumbwheel, strap, device).
        /// </summary>
        public List<IoAddress>? Addresses { get; set; }

        /// <summary>
        /// The registers, by offset from the card's base address.
        /// </summary>
        public List<IoRegister>? Registers { get; set; }

        /// <summary>
        /// The bits of the registers.
        /// </summary>
        public List<IoBit>? Bits { get; set; }

        /// <summary>
        /// Whether and how the card does DMA.
        /// </summary>
        public IoFact? Dma { get; set; }

        /// <summary>
        /// Further facts that fit no field above (a strap's meaning, a timing, a note on a
        /// drawing), each with its source.
        /// </summary>
        public List<IoFact>? Facts { get; set; }

        /// <summary>
        /// Places where the sources disagree, each side with its source.
        /// </summary>
        public List<IoConflict>? Conflicts { get; set; }

        /// <summary>
        /// The emulator classes that model the card, so a fact marked emulator-only can be found.
        /// </summary>
        public List<IoEmulator>? Emulators { get; set; }

        /// <summary>
        /// The documents that describe the card, in words.
        /// </summary>
        public List<string>? Documents { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One address range of a card: its IOX addresses, ident code, interrupt levels and DMA for
    /// one setting. All numbers octal, as text, the way the manuals write them.
    /// </summary>
    public sealed class IoAddress
    {
        /// <summary>
        /// The IOX addresses, such as "300-307" or "1560-1567"; "unknown" when no source gives it.
        /// </summary>
        public string Range { get; set; } = "";

        /// <summary>
        /// What picks this range: the thumbwheel or strap setting, the device ("terminal 1").
        /// </summary>
        public string? Setting { get; set; }

        /// <summary>
        /// The ident code(s) the card answers with, octal.
        /// </summary>
        public string? Ident { get; set; }

        /// <summary>
        /// The interrupt level(s), such as "12 input, 10 output".
        /// </summary>
        public string? Levels { get; set; }

        /// <summary>
        /// DMA for this range, in words ("yes", "no").
        /// </summary>
        public string? Dma { get; set; }

        /// <summary>
        /// Where it comes from.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;

        /// <summary>
        /// The status as the research wrote it (such as "PROVEN, MATCHES-SINTRAN"), word for word.
        /// </summary>
        public string? Status { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One IOX register of a card.
    /// </summary>
    public sealed class IoRegister
    {
        /// <summary>
        /// The offset from the card's base address, octal, such as "0" or "5"; may name a
        /// condition ("4 (CWR15 = 1)").
        /// </summary>
        public string Offset { get; set; } = "";

        /// <summary>
        /// The IOX address at the default setting, octal, when the source gives one.
        /// </summary>
        public string? Iox { get; set; }

        /// <summary>
        /// Read or write.
        /// </summary>
        public IoAccess Access { get; set; } = IoAccess.Unknown;

        /// <summary>
        /// The register's name, such as "input status".
        /// </summary>
        public string? Name { get; set; }

        /// <summary>
        /// What it does, in words.
        /// </summary>
        public string? Meaning { get; set; }

        /// <summary>
        /// Where it comes from: manual, SINTRAN source, emulator code, with places.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;

        /// <summary>
        /// The status as the research wrote it, word for word.
        /// </summary>
        public string? Status { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One bit (or a group of bits) of a register.
    /// </summary>
    public sealed class IoBit
    {
        /// <summary>
        /// The register the bit is in, as its IOX address or offset ("302", "+4") or its name.
        /// </summary>
        public string Register { get; set; } = "";

        /// <summary>
        /// The bit number(s), such as "3" or "11-12".
        /// </summary>
        public string Bit { get; set; } = "";

        /// <summary>
        /// The bit's name.
        /// </summary>
        public string? Name { get; set; }

        /// <summary>
        /// What it means.
        /// </summary>
        public string? Meaning { get; set; }

        /// <summary>
        /// Read or write.
        /// </summary>
        public IoAccess Access { get; set; } = IoAccess.Unknown;

        /// <summary>
        /// Where it comes from.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;

        /// <summary>
        /// The status as the research wrote it, word for word.
        /// </summary>
        public string? Status { get; set; }
    }

    /// <summary>
    /// One fact with its source.
    /// </summary>
    public sealed class IoFact
    {
        /// <summary>
        /// The fact, in words.
        /// </summary>
        public string Text { get; set; } = "";

        /// <summary>
        /// Where it comes from.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;

        /// <summary>
        /// The status as the research wrote it, word for word.
        /// </summary>
        public string? Status { get; set; }
    }

    /// <summary>
    /// A place where sources disagree. Every side is kept; none is chosen.
    /// </summary>
    public sealed class IoConflict
    {
        /// <summary>
        /// What the disagreement is about.
        /// </summary>
        public string What { get; set; } = "";

        /// <summary>
        /// What each source says (at least one; the research text may hold both sides in one).
        /// </summary>
        public List<IoFact> Sides { get; set; } = new();
    }

    /// <summary>
    /// One emulator class that models the card.
    /// </summary>
    public sealed class IoEmulator
    {
        /// <summary>
        /// The emulator: "RetroCore" or "nd100x".
        /// </summary>
        public string Emulator { get; set; } = "";

        /// <summary>
        /// The class or file, with lines.
        /// </summary>
        public string? Code { get; set; }

        /// <summary>
        /// Whether the machine creates it, in words.
        /// </summary>
        public string? Wired { get; set; }
    }

    /// <summary>
    /// One bus signal a CPU card drives (the "drives" list).
    /// </summary>
    public sealed class IoDrive
    {
        /// <summary>
        /// The signal name as the bus signal catalogue writes it, such as <c>BIOXE</c>.
        /// </summary>
        public string Signal { get; set; } = "";

        /// <summary>
        /// What the card does with it, in words.
        /// </summary>
        public string? What { get; set; }

        /// <summary>
        /// Where it comes from.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;
    }

    /// <summary>
    /// One bus cycle a CPU card starts (the "cycles" list).
    /// </summary>
    public sealed class IoCycle
    {
        /// <summary>
        /// The cycle's name in the bus signal catalogue, such as <c>iox write</c>.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// What happens, in words.
        /// </summary>
        public string? What { get; set; }

        /// <summary>
        /// Where it comes from.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;
    }

    /// <summary>
    /// A device built onto the card (the "builtIn" list): its name and where it answers.
    /// </summary>
    public sealed class IoBuiltIn
    {
        /// <summary>
        /// The device, such as "console terminal 1".
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// Its IOX addresses (octal), or <c>unknown</c>.
        /// </summary>
        public string? Range { get; set; }

        /// <summary>
        /// The strap or setting, if any.
        /// </summary>
        public string? Setting { get; set; }

        /// <summary>
        /// Its ident code.
        /// </summary>
        public string? Ident { get; set; }

        /// <summary>
        /// Its interrupt levels.
        /// </summary>
        public string? Levels { get; set; }

        /// <summary>
        /// Where the facts come from: the source that puts it on this card, and the sources of
        /// its address.
        /// </summary>
        public string? Source { get; set; }

        /// <summary>
        /// How sure it is that the device is on this card.
        /// </summary>
        public IoConfidence Confidence { get; set; } = IoConfidence.Unknown;

        /// <summary>
        /// The research's own status words.
        /// </summary>
        public string? Status { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }
}
