`timescale 1ns / 1ps
//****************************************VSCODE PLUG-IN**********************************//
//----------------------------------------------------------------------------------------
// IDE :                   VSCODE     
// VSCODE plug-in version: Verilog-Hdl-Format-4.5.20260601
// VSCODE plug-in author : Jiang Percy
//----------------------------------------------------------------------------------------
//****************************************Copyright (c)***********************************//
// Copyright(C)            SYSU
// All rights reserved     
// File name:              
// Last modified Date:     2026/06/02 11:51:47
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Simple
// Created date:           2026/06/02 11:51:47
// mail      :             luowj63@mail2.sysu.edu.cn
// Version:                V1.0
// TEXT NAME:              add_32_cla.v
// PATH:                   E:\electronic2\project\verilog_pro\adder_and_mul_experiment\src\rtl\adders\CLA\add_32_cla.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module add_32_cla (
    input  [31:0] A,
    input  [31:0] B,
    input         cin,
    output [31:0] S,
    output        Gm,
    output        Pm,
    output        cout
);
    /******************************* 网表信号 ***********************************/
    wire [1:0] Gi;
    wire [1:0] Pi;
    wire [2:0] CI;

    /******************************* 组合逻辑 ***********************************/
    assign CI[0] = cin;
    assign cout  = CI[2];

    /******************************* 模块例化 ***********************************/
    genvar i;
    generate
        for (i = 0; i < 2; i = i + 1) begin : add_16_cla_inst
            add_16_cla add_16_cla_inst (
                .ain(A[16*i+15:16*i]),
                .bin(B[16*i+15:16*i]),
                .cin(CI[i]),
                .SO (S[16*i+15:16*i]),
                .Gm (Gi[i]),
                .Pm (Pi[i])
            );
        end
    endgenerate

    cla_2_generate cla_2_generate_inst0 (
        .P  (Pi),
        .G  (Gi),
        .cin(cin),
        .Ci (CI[2:1]),
        .Gm (Gm),
        .Pm (Pm)
    );

endmodule
