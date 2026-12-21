module FourBitALU(a, b, cin, less, op, result, cout, G, P, set, overflow); 
input [3:0] a, b; // Inputs to the one-bit ALU. 
input [2:0] op; // 3-bit operation code.  op[2] is the "binv".  op[0] is the least significant bit.
input cin, less;
output [3:0] result; // The result of the ALU (depends on the operation that is chosen) 
output cout; // Carry-out bit of the ALU 
output G, P; // Block generate and propagate of the four-bit ALU 
output set; // This is the set output of the most significant ALU block 
output overflow; // This bit indicates that an overflow has occurred.(Ignores what operation is chosen for ALU)
  
// internal carries
wire C1, C2, C3, C4;

// generate and propogate signals
wire g0, p0, g1, p1, g2, p2, g3, p3;
  
// Sum outputs
wire set0, set1, set2;
wire [3:0] sum_result;
  
assign sum_result = {set, set2, set1, set0};
  
OneBitALU ALU0(a[0], b[0], cin, less, op, result[0], , g0, p0, set0);
  
OneBitALU ALU1(a[1], b[1], C1, 1'b0, op, result[1], , g1, p1, set1);
  
OneBitALU ALU2(a[2], b[2], C2, 1'b0, op, result[2], , g2, p2, set2);
  
OneBitALU ALU3(a[3], b[3], C3, 1'b0, op, result[3], , g3, p3, set);

// Carry Lookahead Adder
CLA CLA1(
    g0, p0, g1, p1, g2, p2, g3, p3, cin, C1, C2, C3, C4, G, P);
  
assign cout = C4;
  
// overflow detection
OverflowDetection4 OD1(a, b, sum_result, op, overflow);

  
endmodule