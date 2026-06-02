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
// Last modified Date:     2026/06/02 11:42:52
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Simple
// Created date:           2026/06/02 11:42:52
// mail      :             luowj63@mail2.sysu.edu.cn
// Version:                V1.0
// TEXT NAME:              add_16_cla.v
// PATH:                   E:\electronic2\project\verilog_pro\adder_and_mul_experiment\src\rtl\adders\CLA\add_16_cla.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

/*******     16位超前加法器    *******/
module add_16_cla (
    input  [15:0] ain,
    input  [15:0] bin,
    input         cin,
    output [15:0] SO,
    output        Gm,
    output        Pm,
    output        CO
);
    /******************************* 网表信号 ***********************************/
    wire [3:0] Gi;
    wire [3:0] Pi;
    wire [4:0] CI;

    /******************************* 组合逻辑 ***********************************/
    assign CI[0] = cin;
    assign CO = CI[4];

    /******************************* 模块例化 ***********************************/
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : add_4_cla_inst
            add_4_cla add_4_cla_inst (
                .ain(ain[4*i+3:4*i]),
                .bin(bin[4*i+3:4*i]),
                .cin(CI[i]),
                .SO (SO[4*i+3:4*i]),
                .Gm (Gi[i]),
                .Pm (Pi[i])
            );
        end
    endgenerate

    cla_4_generate cla_4_generate_inst0 (
        .P  (Pi),
        .G  (Gi),
        .cin(cin),
        .Ci (CI[4:1]),
        .Gm (Gm),
        .Pm (Pm)
    );

endmodule



