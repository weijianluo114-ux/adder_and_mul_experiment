`timescale 1ns / 1ps

module add_32_sqrt (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire        cin,
    output wire [31:0] S,
    output wire        cout
);

    wire [31:0] S_Select0;
    wire [31:0] S_Select1;
    wire [ 5:0] cout_temp0;
    wire [ 5:0] cout_temp1;
    wire [ 4:0] cout_p;

    add_n_rca #(
        .width(2)
    ) add_n_rca_ins1_S1 (
        .A   (A[1:0]),
        .B   (B[1:0]),
        .cin (1'b0),
        .S   (S_Select0[1:0]),
        .cout(cout_temp0[0])
    );

    add_n_rca #(
        .width(2)
    ) add_n_rca_ins1_S2 (
        .A   (A[1:0]),
        .B   (B[1:0]),
        .cin (1'b1),
        .S   (S_Select1[1:0]),
        .cout(cout_temp1[0])
    );

    assign S[1:0] = cin ? S_Select1[1:0] : S_Select0[1:0];
    assign cout_p[0] = cin ? cout_temp1[0] : cout_temp0[0];

    add_n_rca #(
        .width(4)
    ) add_n_rca_ins2_S1 (
        .A   (A[5:2]),
        .B   (B[5:2]),
        .cin (1'b0),
        .S   (S_Select0[5:2]),
        .cout(cout_temp0[1])
    );

    add_n_rca #(
        .width(4)
    ) add_n_rca_ins2_S2 (
        .A   (A[5:2]),
        .B   (B[5:2]),
        .cin (1'b1),
        .S   (S_Select1[5:2]),
        .cout(cout_temp1[1])
    );

    assign S[5:2] = cout_p[0] ? S_Select1[5:2] : S_Select0[5:2];
    assign cout_p[1] = cout_p[0] ? cout_temp1[1] : cout_temp0[1];

    add_n_rca #(
        .width(5)
    ) add_n_rca_ins3_S1 (
        .A   (A[10:6]),
        .B   (B[10:6]),
        .cin (1'b0),
        .S   (S_Select0[10:6]),
        .cout(cout_temp0[2])
    );

    add_n_rca #(
        .width(5)
    ) add_n_rca_ins3_S2 (
        .A   (A[10:6]),
        .B   (B[10:6]),
        .cin (1'b1),
        .S   (S_Select1[10:6]),
        .cout(cout_temp1[2])
    );

    assign S[10:6]   = cout_p[1] ? S_Select1[10:6] : S_Select0[10:6];
    assign cout_p[2] = cout_p[1] ? cout_temp1[2] : cout_temp0[2];

    add_n_rca #(
        .width(6)
    ) add_n_rca_ins4_S1 (
        .A   (A[16:11]),
        .B   (B[16:11]),
        .cin (1'b0),
        .S   (S_Select0[16:11]),
        .cout(cout_temp0[3])
    );

    add_n_rca #(
        .width(6)
    ) add_n_rca_ins4_S2 (
        .A   (A[16:11]),
        .B   (B[16:11]),
        .cin (1'b1),
        .S   (S_Select1[16:11]),
        .cout(cout_temp1[3])
    );

    assign S[16:11]  = cout_p[2] ? S_Select1[16:11] : S_Select0[16:11];
    assign cout_p[3] = cout_p[2] ? cout_temp1[3] : cout_temp0[3];

    add_n_rca #(
        .width(7)
    ) add_n_rca_ins5_S1 (
        .A   (A[23:17]),
        .B   (B[23:17]),
        .cin (1'b0),
        .S   (S_Select0[23:17]),
        .cout(cout_temp0[4])
    );

    add_n_rca #(
        .width(7)
    ) add_n_rca_ins5_S2 (
        .A   (A[23:17]),
        .B   (B[23:17]),
        .cin (1'b1),
        .S   (S_Select1[23:17]),
        .cout(cout_temp1[4])
    );

    assign S[23:17]  = cout_p[3] ? S_Select1[23:17] : S_Select0[23:17];
    assign cout_p[4] = cout_p[3] ? cout_temp1[4] : cout_temp0[4];

    add_n_rca #(
        .width(8)
    ) add_n_rca_ins6_S1 (
        .A   (A[31:24]),
        .B   (B[31:24]),
        .cin (1'b0),
        .S   (S_Select0[31:24]),
        .cout(cout_temp0[5])
    );

    add_n_rca #(
        .width(8)
    ) add_n_rca_ins6_S2 (
        .A   (A[31:24]),
        .B   (B[31:24]),
        .cin (1'b1),
        .S   (S_Select1[31:24]),
        .cout(cout_temp1[5])
    );

    assign S[31:24] = cout_p[4] ? S_Select1[31:24] : S_Select0[31:24];
    assign cout = cout_p[4] ? cout_temp1[5] : cout_temp0[5];


endmodule







