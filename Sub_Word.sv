`timescale 1ns / 1ps

module Sub_Word (
    input  logic [31:0] word_in,
    output logic [31:0] word_out
);

    sbox u_sbox0 (
        .addr(word_in[31:24]),
        .data(word_out[31:24])
    );

    sbox u_sbox1 (
        .addr(word_in[23:16]),
        .data(word_out[23:16])
    );

    sbox u_sbox2 (
        .addr(word_in[15:8]),
        .data(word_out[15:8])
    );

    sbox u_sbox3 (
        .addr(word_in[7:0]),
        .data(word_out[7:0])
    );
endmodule
