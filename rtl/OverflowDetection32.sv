module OverflowDetection32(a, b, result, op, overflow);

input [31:0] a, b, result;
input [2:0] op;

output overflow;

// Signed overflow detection for ADD and SUB
assign overflow = (op[1:0] == 2'b10) &
                  (~(a[31] ^ (b[31] ^ op[2]))) &
                  (a[31] ^ result[31]);

endmodule