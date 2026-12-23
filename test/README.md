# Tests

| Command | What it does |
|---|---|
| `make` | What GitHub runs. It keeps passing when you try the challenges in the README |
| `make strict` | Also checks that every letter, the timing and the switches are exactly as designed |
| `make WAVES=1` | Also writes every signal to `tb.fst`, for [GTKWave](https://gtkwave.sourceforge.net) or [Surfer](https://surfer-project.org) |
| `pytest` | Tests `check_name.py` |

- `check_name.py` checks the line you edit before anything is built.
- `tb.v` holds the design, and `board.py` flips its switches and looks at its display.

To test the finished chip, copy its netlist (`tt_submission/<your top_module>.v` from the gds action) to `gate_level_netlist.v` and run `make GATES=yes`.
