
/*
 * Name speller: your name on the 7-segment display, one letter at a time.
 *
 * Copyright (c) 2026 Thomas McDonagh
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_tmcdonagh_name_speller (
    input  wire [7:0] ui_in,    // Dedicated inputs: the switches
    output wire [7:0] uo_out,   // Dedicated outputs: the 7-segment display
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // ==========================================================================
  // Put your name here, then commit. Up to 12 characters: A-Z 0-9 space - ' . !
  localparam NAME = "THOMAS";
  // ==========================================================================

  localparam LETTERS = $bits(NAME) / 8;

  // The clock ticks 10,000 times a second. Everything here happens in beats of 1000 ticks,
  // so there are ten beats in a second.
  localparam [12:0] SLOW = 1000 - 1;
  localparam [12:0] FAST = 500 - 1;

  // --------------------------------------------------------------------------
  // The switches can move at any moment. Passing them through two registers makes sure
  // the rest of the design only sees them change on a clock tick.

  reg [2:0] switches_first, switches;

  always @(posedge clk) begin
    if (!rst_n) begin
      switches_first <= 0;
      switches <= 0;
    end else begin
      switches_first <= ui_in[2:0];
      switches <= switches_first;
    end
  end

  wire fast = switches[0];
  wire backward = switches[1];
  wire pause = switches[2];

  // --------------------------------------------------------------------------
  // Count ticks into beats, and beats into letters. A letter takes 8 beats: 7 on and 1 dark.
  // Place 0 is the first letter. The place after the last letter is a gap, and stays dark.

  localparam [3:0] GAP = LETTERS;

  reg [12:0] tick;
  reg [2:0] beat;
  reg [3:0] place;

  wire next_beat = tick >= (fast ? FAST : SLOW);

  always @(posedge clk) begin
    if (!rst_n) begin
      tick  <= 0;
      beat  <= 0;
      place <= 0;
    end else if (!pause) begin
      tick <= next_beat ? 13'd0 : tick + 13'd1;
      if (next_beat) begin
        beat <= beat + 3'd1;  // after 7 it starts again at 0
        if (beat == 7) begin
          if (backward) place <= (place == 0) ? GAP : place - 4'd1;
          else place <= (place == GAP) ? 4'd0 : place + 4'd1;
        end
      end
    end
  end

  // --------------------------------------------------------------------------
  // Find the letter for this place, and light its segments.

  // The name is one long number with 8 bits for every letter. The first letter is at the top.
  wire [7:0] letters[0:15];
  genvar i;
  generate
    for (i = 0; i < 16; i = i + 1) begin : each_letter
      if (i < LETTERS) assign letters[i] = NAME[(LETTERS-1-i)*8+:8];
      else assign letters[i] = " ";
    end
  endgenerate

  wire [7:0] segments;

  letter_shape shape (
      .letter  (letters[place]),
      .segments(segments)
  );

  assign uo_out = (beat == 7) ? 8'b0 : segments;

  // The bidirectional pins aren't used.
  assign uio_out = 0;
  assign uio_oe = 0;
  wire _unused = &{ena, uio_in, ui_in[7:3], 1'b0};

endmodule
