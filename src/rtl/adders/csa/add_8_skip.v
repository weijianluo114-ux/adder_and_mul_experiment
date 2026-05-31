`timescale 1ns / 1ps

module add_8_skip #(
    parameter width = 8
) (
    input  wire [width:1] A,
    input  wire [width:1] B,
    input  wire           cin,
    output wire [width:1] S,
    output wire           cout
);

    wire c4;

    add_4_skip #(
        .width(4)
    ) add_4_skip_inst0 (
        .A   (A[4:1]),
        .B   (B[4:1]),
        .cin (cin),
        .S   (S[4:1]),
        .cout(c4)
    );
    add_4_skip #(
        .width(4)
    ) add_4_skip_inst1 (
        .A   (A[8:5]),
        .B   (B[8:5]),
        .cin (c4),
        .S   (S[8:5]),
        .cout(cout)
    );

endmodule
