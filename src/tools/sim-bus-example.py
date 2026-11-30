#!/usr/bin/env python3
#
# SPDX-License-Identifier: MIT
# Copyright (c) 1985-2026 Ronny Hansen
# RetroCore Labs — https://github.com/RetroCoreLabs
#
"""Drive the RetroSchematic logic simulator step by step from Python through its MCP server.

It uses the official MCP Python package (pip install mcp) and the MCP server inside the
RetroSchematic window program: start the window, and the server is on at
http://127.0.0.1:5720/mcp (streamable HTTP). Each call below is one MCP tool; the simulation
stays alive between calls, so a program can set lines, look at the result and decide the
next step.

Run from src/, with the RetroSchematic window running (the sheet opens in that window):

    python tools/sim-bus-example.py
    python tools/sim-bus-example.py --url http://127.0.0.1:5720/mcp \
        --sheet sheets/nord-10/1050-sync-modem-buffer.rsc

What it does on card 2A50 (NORD-10 synchronous modem): logic-only mode, names the NORD-10 bus,
puts address 103 octal (modem 1, ICW) on BA and reads it back, then plays an IOX write, the
NORD-10 bus cycle from ND-06.004.01 (docs/BUS-SIGNALS.md). The card here is not master-cleared
first and the levers of its address switch 15E are not set, so it does not answer: CONNECT stays
X and the step fails, printing why (run 2026-11-30 against the window's server).
"""

import argparse
import asyncio
import os
import sys

try:
    from mcp import ClientSession
    from mcp.client.streamable_http import streamablehttp_client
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


async def main(url, sheet):
    async with streamablehttp_client(url) as (read, write, _):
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
                # the first line only says how many steps failed; the reason is on the lines after it
                print("the IOX cycle failed:", str(e))


if __name__ == "__main__":
    here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--url", default="http://127.0.0.1:5720/mcp")
    p.add_argument("--sheet", default=os.path.join(here, "sheets", "nord-10", "1050-sync-modem-buffer.rsc"))
    a = p.parse_args()
    asyncio.run(main(a.url, a.sheet))
