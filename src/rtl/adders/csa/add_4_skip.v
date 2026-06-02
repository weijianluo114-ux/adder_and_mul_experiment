`timescale 1ns / 1ps

module add_4_skip #(
    parameter width = 4
) (
    input  wire [width:1] A,
    input  wire [width:1] B,
    input  wire           cin,
    output wire [width:1] S,
    output wire           cout
);
    wire [width:1] p;
    wire           cout_fa;
    assign p = A ^ B;
    assign {cout_fa, S} = A + B + {3'b0, cin};
    assign cout = &p ? cin : cout_fa;
endmodule
