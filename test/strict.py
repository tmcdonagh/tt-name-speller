# SPDX-License-Identifier: Apache-2.0
"""Checks this exact design: every letter, the timing and the switches. Run with: make strict"""

import cocotb

from board import display, flip, reset, start, ticks, watch
from check_name import read_name

BEAT = 1000
LETTER = 8 * BEAT
FAST, BACKWARD, PAUSE = 1, 2, 4

# Which segments each letter lights, written down apart from the design.
SHAPES = {
    "0": "abcdef", "1": "bc", "2": "abged", "3": "abgcd", "4": "fgbc", "5": "afgcd", "6": "afgecd",
    "7": "abc", "8": "abcdefg", "9": "abcdfg", "A": "abcefg", "B": "cdefg", "C": "adef", "D": "bcdeg",
    "E": "adefg", "F": "aefg", "G": "acdef", "H": "bcefg", "I": "ef", "J": "bcde", "K": "acefg",
    "L": "def", "M": "abcef", "N": "ceg", "O": "abcdef", "P": "abefg", "Q": "abcfg", "R": "eg",
    "S": "acdfg", "T": "defg", "U": "bcdef", "V": "cde", "W": "bcdefg", "X": "cfg", "Y": "bcdfg",
    "Z": "abdeg", " ": "", "-": "g", "'": "b", ".": ".", "!": "b.",
}


def shape(letter):
    return sum(1 << "abcdefg.".index(segment) for segment in SHAPES[letter.upper()])


def expected(name, backward=False):
    """What each place shows, starting at the first letter. The gap at the end is dark."""
    places = [shape(letter) for letter in name] + [0]
    return [places[0]] + places[:0:-1] if backward else places


async def check_round(dut, places, letter=LETTER):
    for place in places:
        await ticks(dut, letter // 100)
        assert display(dut) == place
        await ticks(dut, letter * 85 // 100)
        assert display(dut) == place
        await ticks(dut, letter * 5 // 100)
        assert display(dut) == 0, "It should be dark between letters"
        await ticks(dut, letter - letter // 100 - letter * 85 // 100 - letter * 5 // 100)


@cocotb.test()
async def spells_the_name_and_repeats(dut):
    await start(dut)
    await check_round(dut, expected(read_name()) * 2)


@cocotb.test()
async def spells_twice_as_fast(dut):
    await start(dut, FAST)
    await check_round(dut, expected(read_name()) * 2, LETTER // 2)


@cocotb.test()
async def spells_backward(dut):
    await start(dut, BACKWARD)
    await check_round(dut, expected(read_name(), backward=True) * 2)


@cocotb.test()
async def pause_holds_the_letter(dut):
    await start(dut)
    await ticks(dut, 500)
    flip(dut, PAUSE)
    await ticks(dut, 10)
    assert set(await watch(dut, 3 * LETTER)) == {expected(read_name())[0]}
    flip(dut, 0)
    seen = await watch(dut, 13 * LETTER)
    assert len(set(seen)) > 1


@cocotb.test()
async def speeding_up_late_in_a_beat_does_not_get_stuck(dut):
    await start(dut)
    await ticks(dut, 900)
    flip(dut, FAST)
    await ticks(dut, 6 * 500 + 200)
    assert display(dut) == 0


@cocotb.test()
async def unused_pins_and_switches_do_nothing(dut):
    await start(dut)
    first = await watch(dut, 20_000)
    flip(dut, 0b11111000)
    await reset(dut)
    assert await watch(dut, 20_000) == first
    assert dut.uio_oe.value == 0
