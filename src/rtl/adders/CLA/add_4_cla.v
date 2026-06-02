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
// Last modified Date:     2026/06/02 11:29:19
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Simple
// Created date:           2026/06/02 11:29:19
// mail      :             luowj63@mail2.sysu.edu.cn
// Version:                V1.0
// TEXT NAME:              add_4_cla.v
// PATH:                   E:\electronic2\project\verilog_pro\adder_and_mul_experiment\src\rtl\adders\CLA\add_4_cla.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module add_4_cla (
    /*******     四位超前加法器    *******/
    input [3:0] ain,
    input [3:0] bin,
    input       cin,

    output [3:0] SO,
    output       Pm,
    output       Gm,
    output       CO
);


    /******************************* 网表信号 ***********************************/
    wire [4:0] CI;
    wire [3:0] Pi;
    wire [3:0] Gi;

    /******************************* 组合逻辑 ***********************************/
    assign CI[0] = cin;
    assign CO = CI[4];


    /******************************* 模块例化 ***********************************/
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : add_1_cla_inst
            add_1_cla add_1_cla_inst0 (
                .ain(ain[i]),
                .bin(bin[i]),
                .cin(CI[i]),

                .SO(SO[i]),
                .Gi(Gi[i]),
                .Pi(Pi[i])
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

