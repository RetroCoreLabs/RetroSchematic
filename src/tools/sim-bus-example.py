#!/usr/bin/env python3
#
# SPDX-License-Identifier: MIT
# Copyright (c) 1985-2026 Ronny Hansen
# RetroCore Labs — https://github.com/RetroCoreLabs
#
"""Drive the RetroSchematic logic simulator step by step from Python through its MCP server.

It uses the official MCP Python package (pip install mcp) and the server built from
RetroSchematic.Mcp (retroschematic-mcp). Each call below is one MCP tool; the simulation
stays alive between calls, so a program can set lines, look at the result and decide the
next step.

Run from src/, after dotnet build RetroSchematic.slnx:

    python tools/sim-bus-example.py
    python tools/sim-bus-example.py --server RetroSchematic.Mcp/bin/Debug/net10.0/retroschematic-mcp.exe \
        --sheet sheets/nord-10/2A50-sync-modem-buffer-1050.rsc

What it does on card 2A50 (NORD-10 synchronous modem): logic-only mode, names the NORD-10 bus,
puts address 103 octal (modem 1, ICW) on BA and reads it back, then plays an IOX write, the
NORD-10 bus cycle from ND-06.004.01 (docs/BUS-SIGNALS.md). The card here is not master-cleared
first, so it may not answer; then the step fails at the 5 us bus timeout and says so.
"""

import argparse
import asyncio
import os
import sys

try:
    from mcp import ClientSession, StdioServerParameters
    from mcp.client.stdio import stdio_client
except ImportError:
    sys.exit("The MCP Python package is not installed: pip install mcp")


def text_of(result):
    """The text of a tool result; a tool that failed raises with its message."""
    parts = []
    for c in result.content:
        if getattr(c, "type", "") == "text":
            parts.append(c.text)
    text = "\n".join(parts)
    if result.isError:
        raise RuntimeError(text)
    return text


async def main(server, sheet):
    params = StdioServerParameters(command=server, args=[])
    async with stdio_client(params) as (read, write):
        async with ClientSession(read, write) as session:
            await session.initialize()

            async def call(name, **args):
                return text_of(await session.call_tool(name, args))

            print(await call("open_sheet", path=os.path.abspath(sheet)))
            # 1. the run's mode: every gate at once, no delays
            print((await call("sim_reset", mode="logic-only")).splitlines()[0])
            # 2. the bus first: it picks the bus catalogue
            print(await call("sim_bus", bus="nord-10"))
            # 3. one step at a time; the simulation is kept between calls
            print(await call("sim_run_script", script="set BA = 0o103\nstable"))
            print(await call("sim_run_script", script="read BA"))
            print(await call("sim_read", target="DEQL_1"))
            # 4. the IOX write cycle from the bus catalogue; no answer fails the tool, loudly
            try:
                print(await call("sim_run_script", script="iox write 0o103 0o2215"))
            except RuntimeError as e:
                print("the IOX cycle failed:", str(e).splitlines()[0])


if __name__ == "__main__":
    here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--server", default=os.path.join(here, "RetroSchematic.Mcp", "bin", "Debug", "net10.0",
                                                     "retroschematic-mcp.exe" if os.name == "nt" else "retroschematic-mcp"))
    p.add_argument("--sheet", default=os.path.join(here, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc"))
    a = p.parse_args()
    asyncio.run(main(a.server, a.sheet))
