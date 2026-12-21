module OverflowDetection4(a, b, result, op, overflow);

input [3:0] a, b, result;
input [2:0] op;

output overflow;

wire add_overflow, sub_overflow;

// Addition overflow
assign add_overflow = (~a[3] & ~b[3] & result[3])
                    | (a[3] & b[3] & ~result[3]);

// Subtraction overflow
assign sub_overflow = (~a[3] & b[3] & result[3])
                    | (a[3] & ~b[3] & ~result[3]);

// Select addition or subtraction overflow
assign overflow = (~op[2] & add_overflow)
                | (op[2] & sub_overflow);

endmodule