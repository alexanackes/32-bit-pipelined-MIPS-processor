module OverflowDetection16(a, b, cin, op, overflow);

input [15:0] a, b;
input cin;
input [2:0] op;
output overflow;

wire [15:0] sum_result;

assign sum_result = a + (b ^ {16{op[2]}}) + {15'b0, cin};

assign overflow = (~(a[15] ^ (b[15] ^ op[2]))) &
                  (a[15] ^ sum_result[15]);

endmodule