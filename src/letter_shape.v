/*
 * The shape of every letter on a 7-segment display.
 *
 * Each 1 lights a segment. From left to right the bits are: dot, g, f, e, d, c, b, a.
 *
 *      aaa
 *     f   b
 *      ggg
 *     e   c
 *      ddd  dot
 *
 * Copyright (c) 2026 Thomas McDonagh
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module letter_shape (
    input  wire [7:0] letter,
    output reg  [7:0] segments
);

  // Small letters look the same as capitals.
  wire is_small = letter >= "a" && letter <= "z";
  wire [7:0] capital = is_small ? letter - 8'd32 : letter;

  always @(*) begin
    case (capital)
      "0": segments = 8'b0_0111111;
      "1": segments = 8'b0_0000110;
      "2": segments = 8'b0_1011011;
      "3": segments = 8'b0_1001111;
      "4": segments = 8'b0_1100110;
      "5": segments = 8'b0_1101101;
      "6": segments = 8'b0_1111101;
      "7": segments = 8'b0_0000111;
      "8": segments = 8'b0_1111111;
      "9": segments = 8'b0_1101111;
      "A": segments = 8'b0_1110111;
      "B": segments = 8'b0_1111100;
      "C": segments = 8'b0_0111001;
      "D": segments = 8'b0_1011110;
      "E": segments = 8'b0_1111001;
      "F": segments = 8'b0_1110001;
      "G": segments = 8'b0_0111101;
      "H": segments = 8'b0_1110110;
      "I": segments = 8'b0_0110000;
      "J": segments = 8'b0_0011110;
      "K": segments = 8'b0_1110101;  // a guess
      "L": segments = 8'b0_0111000;
      "M": segments = 8'b0_0110111;  // a wide N
      "N": segments = 8'b0_1010100;
      "O": segments = 8'b0_0111111;  // the same as 0
      "P": segments = 8'b0_1110011;
      "Q": segments = 8'b0_1100111;
      "R": segments = 8'b0_1010000;
      "S": segments = 8'b0_1101101;  // the same as 5
      "T": segments = 8'b0_1111000;
      "U": segments = 8'b0_0111110;
      "V": segments = 8'b0_0011100;  // a small U
      "W": segments = 8'b0_1111110;  // a U with a bar
      "X": segments = 8'b0_1100100;  // half of one
      "Y": segments = 8'b0_1101110;
      "Z": segments = 8'b0_1011011;  // the same as 2
      "-": segments = 8'b0_1000000;
      "'": segments = 8'b0_0000010;
      ".": segments = 8'b1_0000000;
      "!": segments = 8'b1_0000010;
      default: segments = 8'b0_0000000;  // a space
    endcase
  end

endmodule
