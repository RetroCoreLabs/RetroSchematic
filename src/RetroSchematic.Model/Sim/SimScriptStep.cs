//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// What one recorded script step is.
    /// </summary>
    internal enum SimStepKind
    {
        // a connector pin driven, or a signal forced (NotDriven: let go / force taken away)
        Set,

        // the simulator works out everything set so far, then time may run on
        Settle,

        // an expect: the target must have the value
        Check,

        // a switch lever (Target is REF#LEVER, Value High for on)
        Switch,
    }

    /// <summary>
    /// One recorded step of a script run, with the simulator's time when it happened.
    /// </summary>
    internal readonly record struct SimScriptStep(SimStepKind Kind, long TimePs, string Target, SimValue Value);
}
