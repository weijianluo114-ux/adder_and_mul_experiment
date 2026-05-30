`timescale 1ns / 1ps

module add_32_skip_pipeline #(
    parameter width = 32
) (
    input wire             clk,
    input wire [width-1:0] A,
    input wire [width-1:0] B,
    input wire             cin,

    output wire [width-1:0] S,
    output wire             cout
);
    reg  [15:0] A_reg;
    reg  [15:0] B_reg;
    reg         c_reg;
    reg  [15:0] S_reg;
    wire [15:0] S_out;
    wire        c_temp;

    always @(posedge clk) begin
        A_reg <= A[31:16];
        B_reg <= B[31:16];
        S_reg <= S_out;
        c_reg <= c_temp;
    end

    assign S[15:0] = S_reg;

    add_32_skip #(
        .width(16)
    ) u0 (
        .A   (A[15:0]),
        .B   (B[15:0]),
        .cin (cin),
        .S   (S_out),
        .cout(c_temp)
    );

    add_32_skip #(
        .width(16)
    ) u1 (
        .A   (A_reg),
        .B   (B_reg),
        .cin (c_reg),
        .S   (S[31:16]),
        .cout(cout)
    );

endmodule

