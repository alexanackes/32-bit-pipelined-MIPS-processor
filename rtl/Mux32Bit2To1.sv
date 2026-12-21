module Mux32Bit2To1(a, b, op, result);

input [31:0] a, b;
input op;
output [31:0] result;
reg [31:0] result;

always @(a or b or op) begin
    if (op == 0)
        result = a;
    else
        result = b;
end

endmodule