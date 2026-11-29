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
}
