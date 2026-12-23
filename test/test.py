# SPDX-License-Identifier: Apache-2.0
"""What GitHub checks on every push: the display shows something, it changes, and reset works.

These tests don't look for a particular name or speed, so they keep passing when you change
those. "make strict" checks this design exactly as it was written.
"""

import cocotb

from board import reset, start, watch

WHOLE_NAME = 13 * 8 * 1000  # ticks, for the longest name


@cocotb.test()
async def spells_something(dut):
    await start(dut)
    seen = await watch(dut, WHOLE_NAME)
    assert any(seen), "The display stays dark"
    assert len(set(seen)) > 1, "The display never changes"


@cocotb.test()
async def reset_starts_again(dut):
    await start(dut)
    first = await watch(dut, 20_000)
    await reset(dut)
    assert await watch(dut, 20_000) == first, "After a reset the design should start from the beginning"
