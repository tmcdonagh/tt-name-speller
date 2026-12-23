![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# Name speller

Your name on the 7-segment display of a Tiny Tapeout board, one letter at a time. Nothing to plug in.

![The display spelling THOMAS, letter by letter](docs/demo.gif)

This is a [Tiny Tapeout](https://tinytapeout.com) design: fewer than a hundred logic cells that can be loaded onto an FPGA today, or made into a real chip. There is no processor and no software in it.

## Put your name in it

1. Press **Use this template** at the top of this page, then **Create a new repository**. Keep it public.
2. In your new repo, open [src/project.v](src/project.v), press the pencil, and change the name near the top:

   ```verilog
   localparam NAME = "THOMAS";
   ```

   Up to 12 characters: A-Z, 0-9, spaces and `-` `'` `.` `!`
3. Press **Commit changes**. GitHub now builds your chip and your FPGA file. This takes about 10 minutes, and you can watch it in the **Actions** tab.
4. Open [flash.mcdonaghcorp.com](https://flash.mcdonaghcorp.com), paste the link of your repo, and load it onto a Tiny Tapeout FPGA board.

If something goes wrong with your name, the Actions tab says what to change.

## Using it

You only need a Tiny Tapeout FPGA board.

| Switch | What it does while it is on |
|---|---|
| 1 | twice as fast |
| 2 | backward |
| 3 | pause |

Seven segments aren't enough for every letter, so K, M, V, W and X take some imagination:

![Every letter, number and sign on the display](docs/letters.png)

## How it works

The board's clock ticks 10,000 times a second. The design counts those ticks into beats, and the beats into letters. For every letter it switches on the right segments, and it leaves a short dark moment in between so you can see double letters.

- [src/project.v](src/project.v) has your name, the counting and the switches. Start here.
- [src/letter_shape.v](src/letter_shape.v) has the shape of every letter, drawn with 1s and 0s.

Your name isn't stored in a memory. The tools turn the letters you used into logic gates and leave the others out, so your name decides how the chip is wired.

## Now try changing...

From easy to hard. The checks on GitHub don't mind any of these.

1. **A letter.** Redraw one in `letter_shape.v`. Can you make a better K?
2. **The speed.** `SLOW` is how many ticks a beat takes. What happens with `3000 - 1`?
3. **The dot.** It is only used for `.` and `!`. Light it during every letter, but not during the gap at the end.
4. **Light and dark.** `ui_in[3]` is switch 4, and it does nothing yet. Make it swap what is lit and what is dark.
5. **There and back.** Spell the name forward, then backward, then forward again, without touching a switch.

## Make it a real chip

A design on an FPGA is gone when you load the next one. To have your name in silicon for good, submit it to a Tiny Tapeout shuttle:

1. Give your design its own name. It has to start with `tt_um_`, and has to be the same in two places: `top_module` in [info.yaml](info.yaml) and the `module` line in [src/project.v](src/project.v). For example `tt_um_yourgithubname_name_speller`.
2. Put your own title, author and description in [info.yaml](info.yaml), and describe what you changed in [docs/info.md](docs/info.md).
3. For a 3D view of your chip, turn on GitHub Pages: **Settings**, **Pages**, and choose **GitHub Actions** as the source. Until you do, the last step of the gds action (`viewer`) fails. The FPGA flasher doesn't mind that.
4. Check that the gds, docs and test actions are green, then submit your repo at [app.tinytapeout.com](https://app.tinytapeout.com). Submitting costs money.

An FPGA starts with everything at zero and a chip starts out random, so reset every register you add.

## Testing on your own computer

With Icarus Verilog and Python installed:

```
cd test
pip install -r requirements.txt
make          # what GitHub runs
make strict   # also checks that every letter, the timing and the switches are exactly as designed
```

`make strict` stops passing once you change how the design works. That's fine.

## AI Usage

This project uses AI heavily. Thomas McDonagh came up with the idea, chose what it should do and approved the design. Claude (Opus 5.6) wrote the Verilog, the tests and the documentation, apart from the parts listed under Credits.

## Credits

- The project layout is Tiny Tapeout's [Verilog template](https://github.com/TinyTapeout/ttsky-verilog-template) (Apache 2.0).

The rest was made for this project, as described under AI Usage. License: [Apache 2.0](LICENSE).
