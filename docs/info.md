## How it works

A clock of 10 kHz is counted into beats of a tenth of a second, and the beats into letters. Each letter shows for 0.7 seconds and is followed by 0.1 seconds of darkness. After the last letter there is a gap of 0.8 seconds.

The letters are constants, so only the letters in the name become logic.

## How to test

Give it a 10 kHz clock and reset it. The name appears on the 7-segment display, one letter at a time.

`ui[0]` makes it twice as fast, `ui[1]` spells backward and `ui[2]` pauses.

## External hardware

None. It uses the switches and the 7-segment display on the board.
