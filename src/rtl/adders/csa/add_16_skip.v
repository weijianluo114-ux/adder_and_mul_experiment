`timescale 1ns / 1ps

module add_16_skip #(
    parameter width = 16
) (
    input  wire [width:1] A,
    input  wire [width:1] B,
    input  wire           cin,
    output wire [width:1] S,
    output wire           cout
);

    wire c8;

    add_8_skip #(
        .width(8)
    ) add_8_skip_inst0 (
        .A   (A[8:1]),
        .B   (B[8:1]),
        .cin (cin),
        .S   (S[8:1]),
        .cout(c8)
    );
    add_8_skip #(
        .width(8)
    ) add_8_skip_inst1 (
        .A   (A[16:9]),
        .B   (B[16:9]),
        .cin (c8),
        .S   (S[16:9]),
        .cout(cout)
    );

endmodule
