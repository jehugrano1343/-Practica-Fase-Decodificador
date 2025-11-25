module DE_EX (
    input  wire        clk,
    input  wire        rst,
    input  wire [31:0] pc_in,
    input  wire [31:0] rd1_in,
    input  wire [31:0] rd2_in,
    input  wire [31:0] imm_in,
    input  wire [3:0]  alu_op_in,
    input  wire        reg_we_in,
    output reg  [31:0] pc_out,
    output reg  [31:0] rd1_out,
    output reg  [31:0] rd2_out,
    output reg  [31:0] imm_out,
    output reg  [3:0]  alu_op_out,
    output reg         reg_we_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc_out     <= 32'b0;
            rd1_out    <= 32'b0;
            rd2_out    <= 32'b0;
            imm_out    <= 32'b0;
            alu_op_out <= 4'b0000;
            reg_we_out <= 1'b0;
        end else begin
            pc_out     <= pc_in;
            rd1_out    <= rd1_in;
            rd2_out    <= rd2_in;
            imm_out    <= imm_in;
            alu_op_out <= alu_op_in;
            reg_we_out <= reg_we_in;
        end
    end
endmodule
