module SignExtension(a, result);

input [15:0] a;
output [31:0] result;
reg [31:0] result;

always @(a) begin
    if (a[15] == 0)
        result = {16'h0000, a};
    else
        result = {16'hFFFF, a};
end

endmodule

