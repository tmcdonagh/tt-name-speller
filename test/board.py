# SPDX-License-Identifier: Apache-2.0
"""A pretend board: switches to set, and a display to look at."""

import cocotb
from cocotb.triggers import FallingEdge, Timer

CLOCK_NS = 100_000  # 10,000 ticks a second


async def start(dut, switches=0):
    """Turn the board on."""
    dut.ena.value = 1
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    flip(dut, switches)
    await FallingEdge(dut.clk)
    await reset(dut)


async def reset(dut):
    dut.rst_n.value = 0
    await ticks(dut, 10)
    dut.rst_n.value = 1


def flip(dut, switches):
    """Set all eight switches. Bit 0 is switch 1."""
    dut.ui_in.value = switches


async def ticks(dut, count):
    """Let some clock ticks go by. Everything here happens halfway between two ticks."""
    await Timer(count * CLOCK_NS, "ns")


def display(dut):
    """What the display shows: bits 0 to 6 are segments a to g, and bit 7 is the dot."""
    assert dut.uo_out.value.is_resolvable, f"Some outputs are undefined: {dut.uo_out.value}"
    return int(dut.uo_out.value)


async def watch(dut, count, every=100):
    """What the display shows from now on, looked at regularly."""
    seen = []
    for _ in range(count // every):
        seen.append(display(dut))
        await ticks(dut, every)
    return seen
