`timescale 1ns / 1ps

module KeySchedule (
    input  logic [127:0] key,
    output logic [127:0] round_key[0:10]
);
    logic [31:0] W       [0:43];
    logic [31:0] rot_out [1:10];
    logic [31:0] sub_out [1:10];
    logic [31:0] rcon_out[1:10];

    // W[0..3] = 원본 키
    assign W[0] = key[127:96];
    assign W[1] = key[95:64];
    assign W[2] = key[63:32];
    assign W[3] = key[31:0];

    // 라운드별 RotWord → SubWord → RCON 인스턴스 (r = 1~10)
    genvar r;
    generate
        for (r = 1; r <= 10; r++) begin : gen_g
            Rot_Word u_rot (
                .word_in (W[r*4-1]),
                .word_out(rot_out[r])
            );
            Sub_Word u_sub (
                .word_in (rot_out[r]),
                .word_out(sub_out[r])
            );
            RCON u_rcon (
                .round_idx(4'(r)),
                .rcon_out (rcon_out[r])
            );
        end
    endgenerate

    // W[4..43] 계산
    // i % 4 == 0 : W[i] = W[i-4] ^ SubWord(RotWord(W[i-1])) ^ RCON[i/4]
    // 나머지    : W[i] = W[i-4] ^ W[i-1]
    genvar i;
    generate
        for (i = 4; i <= 43; i++) begin : gen_w
            if (i % 4 == 0) begin
                assign W[i] = W[i-4] ^ sub_out[i/4] ^ rcon_out[i/4];
            end else begin
                assign W[i] = W[i-4] ^ W[i-1];
            end
        end
    endgenerate

    // 라운드 키 묶기 (round 0~10)
    genvar k;
    generate
        for (k = 0; k <= 10; k++) begin : gen_rk
            assign round_key[k] = {W[k*4], W[k*4+1], W[k*4+2], W[k*4+3]};
        end
    endgenerate

endmodule
