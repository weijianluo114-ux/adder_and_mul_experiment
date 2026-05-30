`timescale 1ns / 1ps

module add_n_sqrt #(
    parameter width = 4
) (
    input  wire [width-1:0] A,
    input  wire [width-1:0] B,
    input  wire             cin,
    output wire [width-1:0] S,
    output wire             cout

);
    wire [width:1] p;
    wire           cout_fa;
    assign p = A ^ B;
    assign {cout_fa, S} = A + B + cin;
    assign cout = &p ? cin : cout_fa;
    //assign {cout, S} = A + B + cin;

endmodule


