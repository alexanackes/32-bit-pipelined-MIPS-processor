module ALU16Bit(a, b, cin, less, op,
                result, cout, set, zero,
                g, p, overflow);

input [15:0] a, b;
input cin, less;
input [2:0] op;

output [15:0] result;
output cout, set, zero, g, p, overflow;
 
// Internal carry signals
wire C1, C2, C3, C4;

// Generate and propagate signals
wire g0, p0, g1, p1, g2, p2, g3, p3;

// Set outputs from each 4-bit ALU
wire set0, set1, set2, set3;
  
FourBitALU ALU0(
  a[3:0], b[3:0], cin, less, op,
  result[3:0], , g0, p0, set0, 
);
  
FourBitALU ALU1(
  a[7:4], b[7:4], C1, 1'b0, op,
  result[7:4], , g1, p1, set1, 
);

FourBitALU ALU2(
  a[11:8], b[11:8], C2, 1'b0, op,
  result[11:8], , g2, p2, set2, 
);

FourBitALU ALU3(
  a[15:12], b[15:12], C3, 1'b0, op,
  result[15:12], , g3, p3, set3, 
);
  
CLA CLA1(
  g0, p0, g1, p1, g2, p2, g3, p3,
  cin, C1, C2, C3, C4, g, p
);
assign cout = C4;
assign set = set3;
  
assign zero = (result == 16'b0);
  
OverflowDetection16 OD1(
    a, b, cin, op, overflow
);
  
endmodule
