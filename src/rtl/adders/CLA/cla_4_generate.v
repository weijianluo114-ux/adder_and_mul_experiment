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
// Last modified Date:     2026/06/02 11:33:32
// Last Version:           V1.0
// Descriptions:           
//----------------------------------------------------------------------------------------
// Created by:             Simple
// Created date:           2026/06/02 11:33:32
// mail      :             luowj63@mail2.sysu.edu.cn
// Version:                V1.0
// TEXT NAME:              cla_4_generate.v
// PATH:                   E:\electronic2\project\verilog_pro\adder_and_mul_experiment\src\rtl\adders\CLA\cla_4_generate.v
// Descriptions:           
//                         
//----------------------------------------------------------------------------------------
//****************************************************************************************//

/************  4位超前进位部件CLA 专门用来计算进位的**********/
module cla_4_generate (
    input  [3:0] P,
    input  [3:0] G,
    input        cin,
    output [4:1] Ci,
    output       Gm,
    output       Pm
);


    assign Ci[1] = G[0] | (P[0] & cin);
    assign Ci[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & cin);
    assign Ci[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & cin);
    assign Ci[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & cin);

    assign Gm = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]);  // 可以从ci4，也就是最终进位输出CO得到，从ci4可以看出，
    // 整个进位输出由两个部分构成，G和P的函数，以及有cin的函数
    // 我们之前令与cin无关的项为Gi，与cin有关的为Pi。可以得到
    // 可以得到每四位的进位函数和进位传送函数

    assign Pm = P[3] & P[2] & P[1] & P[0];


endmodule

