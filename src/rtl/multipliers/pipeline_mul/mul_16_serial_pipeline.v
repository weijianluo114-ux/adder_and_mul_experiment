`timescale 1ns / 1ps

module mul_16_serial_pipeline #(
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

    reg  [      5:1] cnt;
    wire [width*2:1] sum;
    wire [width*2:1] in_a;
    wire [width*2:1] in_b;

    //计数器，5位，最高31
    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) cnt <= 5'b0;
        else if (en) cnt <= cnt + 1'b1;
        else if (cnt == 5'd31) cnt <= 5'b0;
        else if (cnt != 5'b0) cnt <= cnt + 1'b1;
    end


    //产生部分积的过程
    //首先，判断B的第cnt位是否为1，若为1则将A补0并移位cnt个，否则若B为0则选择对应的in_a为全0
    assign in_a = B[cnt[5:2]] ? ({{width{1'b0}}, A} << cnt[5:2]) : {width * 2{1'b0}};
    //使能的时候全0，否则连接S
    assign in_b = en ? {width * 2{1'b0}} : S;

    add_32_skip_pipeline #(
        .width(width * 2)
    ) add_32_skip_pipeline_inst (
        .clk (clk),
        .A   (in_a),
        .B   (in_b),
        .cin (1'b0),
        .S   (sum),
        .cout()
    );

    //使能或者计数器为0时，S由sum给出
    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) S <= {width * 2{1'b0}};
        else if (en | (cnt != 5'b0)) S <= sum;
    end

    //有效信号产生逻辑
    always @(posedge clk or negedge rst_n) begin
        if (rst_n == 1'b0) valid <= 1'b0;
        else if (cnt == 5'd31) valid <= 1'b1;
        //有效信号只产生一个周期
        else if (valid == 1'b1) valid <= 1'b0;
    end

endmodule

