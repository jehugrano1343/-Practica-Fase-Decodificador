module Quesadilla(
    input  wire        clk,
    input  wire        rst,
    input  wire        pc_src,
    input  wire        reg_dst,
    input  wire        reg_we,
    input  wire [3:0]  alu_op,
    output wire [31:0] instr,
    output wire [31:0] pc_value,
    output wire [31:0] alu_y
);
    wire [31:0] pc_next;
    wire [31:0] pc_plus4;
    wire [31:0] rd1, rd2;
    wire [4:0]  rs   = instr[25:21];
    wire [4:0]  rt   = instr[20:16];
    wire [4:0]  rd   = instr[15:11];
    wire [4:0]  wr_addr;

    PC u_pc(
        .clk(clk),
        .rst(rst),
        .next_pc(pc_next),
        .pc(pc_value)
    );

    sumador u_add4(
        .a(pc_value),
        .b(32'd4),
        .y(pc_plus4)
    );

    MemInst u_imem(
        .addr(pc_value),
        .instr(instr)
    );

    Mux2 #(5) u_mux_regdst(
        .a(rt),
        .b(rd),
        .sel(reg_dst),
        .y(wr_addr)
    );

    BancoRegistros u_rf(
        .clk(clk),
        .rst(rst),
        .we(reg_we),
        .ra1(rs),
        .ra2(rt),
        .wa(wr_addr),
        .wd(alu_y),
        .rd1(rd1),
        .rd2(rd2)
    );

    Burrito u_burrito(
        .a(rd1),
        .b(rd2),
        .op(alu_op),
        .y(alu_y)
    );

    Mux2 #(32) u_mux_pcsrc(
        .a(pc_plus4),
        .b(alu_y),
        .sel(pc_src),
        .y(pc_next)
    );
endmodule
