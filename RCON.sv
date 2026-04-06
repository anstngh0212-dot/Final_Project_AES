`timescale 1ns / 1ps

module RCON (
    input  logic [ 3:0] round_idx,  // 1 ~ 10
    output logic [31:0] rcon_out    // {Rcon값, 8'h00, 8'h00, 8'h00}
);

    always_comb begin
        case (round_idx)
            4'd1: rcon_out = 32'h01000000;
            4'd2: rcon_out = 32'h02000000;
            4'd3: rcon_out = 32'h04000000;
            4'd4: rcon_out = 32'h08000000;
            4'd5: rcon_out = 32'h10000000;
            4'd6: rcon_out = 32'h20000000;
            4'd7: rcon_out = 32'h40000000;
            4'd8: rcon_out = 32'h80000000;
            4'd9: rcon_out = 32'h1b000000;
            4'd10: rcon_out = 32'h36000000;
            default: rcon_out = 32'h00000000;
        endcase
    end
endmodule
