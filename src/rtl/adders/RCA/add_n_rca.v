`timescale 1ns / 1ps
//****************************************VSCODE PLUG-IN**********************************//
//----------------------------------------------------------------------------------------
// IDE :                   VSCODE     
// VSCODE plug-in version: Verilog-Hdl-Format-4.3.20260413
// VSCODE plug-in author : Jiang Percy
//----------------------------------------------------------------------------------------
//****************************************Copyright (c)***********************************//
// Copyright(C)            SYSU
// All rights reserved     
// File name:              
// Last modified Date:     2026/05/31 20:36:59
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Simple
// Created date:           2026/05/31 20:36:59
// mail      :             luowj63@mail2.sysu.edu.cn
// Version:                V1.0
// TEXT NAME:              add_n_rca.v
// PATH:                   E:\electronic2\project\verilog_pro\adder_and_mul_experiment\src\rtl\adders\RCA\add_n_rca.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

module add_n_rca #(
    parameter width = 32
) (
    input  wire [width-1:0] A,
    input  wire [width-1:0] B,
    input  wire             cin,
    output wire [width-1:0] S,
    output wire             cout
);

    /******************************* 网表信号 ***********************************/
    wire [width-1:0] G;  //进位产生信号
    wire [width-1:0] P;  //进位传播信号

    wire [width-1:0] C;

    /******************************* 组合逻辑 ***********************************/
    assign G = A & B;  //进位产生
    assign P = A ^ B;  //进位传播

    assign C = G | (P & {C[width-2:0], cin});
    assign S = P ^ {C[width-2:0], cin};

    assign cout = C[width-1];

endmodule
