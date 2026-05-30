`timescale 1ns / 1ps

module mul_16_serial #(
    parameter width = 16
) (
    input  wire             clk,
    input  wire             rst_n,
    input  wire             en,
    input  wire [width-1:0] A,
    input  wire [width-1:0] B,
    output reg              valid,
    output reg  [width*2:1] S
);

    reg  [      4:1] cnt;
    wire [width*2:1] sum;
    wire [width*2:1] in_a;
    wire [width*2:1] in_b;

    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) cnt <= 4'b0;
        else if (en) cnt <= cnt + 1'b1;
        else if (cnt == 4'd15) cnt <= 4'b0;
        else if (cnt != 4'b0) cnt <= cnt + 1'b1;
    end

    assign in_a = B[cnt] ? ({{width{1'b0}}, A} << cnt) : {width * 2{1'b0}};
    assign in_b = en ? {width * 2{1'b0}} : S;

    add_32_skip #(
        .width(width * 2)
    ) add_32_skip_inst (
        .A   (in_a),
        .B   (in_b),
        .cin (1'b0),
        .S   (sum),
        .cout()
    );

    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) S <= {width * 2{1'b0}};
        else if (en | (cnt != 4'b0)) S <= sum;
    end

    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) valid <= 1'b0;
        else if (cnt == 4'd15) valid <= 1'b1;
        else if (valid == 1'b1) valid <= 1'b0;
    end

endmodule
