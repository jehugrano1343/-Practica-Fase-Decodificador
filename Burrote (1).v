module Burrote(
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [3:0]  op,
    output reg  [31:0] y,
    output reg         zero
);
    always @(*) begin
        case (op)
            4'b0000: y = a + b;
            4'b0001: y = a - b;
            4'b0010: y = a & b;
            4'b0011: y = a | b;
            4'b0100: y = a ^ b;
            4'b0101: y = (a < b) ? 1 : 0;
            default: y = 32'b0;
        endcase
        zero = (y == 0);
    end
endmodule
