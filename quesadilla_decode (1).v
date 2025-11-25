module quesadilla_decode (
    input  wire        clk,
    input  wire        rst
);
    wire [31:0] pc_f, instr_f;
    wire [31:0] pc_d, instr_d;
    wire [31:0] rd1_d, rd2_d, imm_d;
    wire [3:0]  alu_op_d;
    wire        reg_we_d;

    wire [31:0] pc_e, rd1_e, rd2_e, imm_e;
    wire [3:0]  alu_op_e;
    wire        reg_we_e;

    wire [31:0] alu_y_e;
    wire        zero_e;

    Quesadilla fetch_unit (
        .clk(clk),
        .rst(rst),
        .pc_src(1'b0),
        .reg_dst(1'b0),
        .reg_we(1'b0),
        .alu_op(4'b0000),
        .instr(instr_f),
        .pc_value(pc_f),
        .alu_y()
    );

    CF_DE buf_cf_de (
        .clk(clk),
        .rst(rst),
        .pc_in(pc_f),
        .instr_in(instr_f),
        .pc_out(pc_d),
        .instr_out(instr_d)
    );

    wire [4:0] rs = instr_d[25:21];
    wire [4:0] rt = instr_d[20:16];
    wire [15:0] imm = instr_d[15:0];
    assign imm_d = {{16{imm[15]}}, imm};

    BancoRegistros decode_regs (
        .clk(clk),
        .rst(rst),
        .we(1'b0),
        .ra1(rs),
        .ra2(rt),
        .wa(5'd0),
        .wd(32'd0),
        .rd1(rd1_d),
        .rd2(rd2_d)
    );

    assign alu_op_d = 4'b0000;
    assign reg_we_d = 1'b0;

    DE_EX buf_de_ex (
        .clk(clk),
        .rst(rst),
        .pc_in(pc_d),
        .rd1_in(rd1_d),
        .rd2_in(rd2_d),
        .imm_in(imm_d),
        .alu_op_in(alu_op_d),
        .reg_we_in(reg_we_d),
        .pc_out(pc_e),
        .rd1_out(rd1_e),
        .rd2_out(rd2_e),
        .imm_out(imm_e),
        .alu_op_out(alu_op_e),
        .reg_we_out(reg_we_e)
    );

    Burrote ex_alu (
        .a(rd1_e),
        .b(rd2_e),
        .op(alu_op_e),
        .y(alu_y_e),
        .zero(zero_e)
    );

endmodule
