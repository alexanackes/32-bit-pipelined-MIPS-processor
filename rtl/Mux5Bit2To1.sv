module Mux5Bit2To1(a, b, op, result);

input [4:0] a, b;
input op;
output [4:0] result;
reg [4:0] result;

always @(a or b or op) begin
    if (op == 0)
        result = a;
    else
        result = b;
end

endmodule
