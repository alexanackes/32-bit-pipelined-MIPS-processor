module OneBitALU(a, b, cin, less, op, result, cout, g, p, set);
  
input a, b, cin; // Inputs to the one-bit ALU, "cin" is the carry-in bit. 
input [2:0] op;  // 3-bit operation code.  op[2] is the "binv".  op[0] is the least significant bit. 
input less;    // This input will be set as 0 for all ALUs but the one corresponding to the most-significant bit. 
output result; // The result of the ALU (depends on the operation that is chosen) 
output cout;   // Carry out bit of the adder 
output g, p;   // Generate and propagate signals that are to be used by the CLA unit 
output set;    // This is the "sum" output of the full-adder.
  
wire b_inv;
wire and_result, or_result;
  
// invert b when op[2] = 1
assign b_inv = op[2] ^ b;

// carry cout from adder
assign cout = g | (p & cin);
  
// generate and propogate
assign g = a & b_inv;
assign p = a | b_inv;
  
// sum
assign set = a ^ b_inv ^ cin;
  
// AND and OR
assign and_result = a & b_inv;
assign or_result = a | b_inv;
  
// result
assign result = (~op[1] & ~op[0] & and_result) | (~op[1] &  op[0] & or_result) | ( op[1] & ~op[0] & set) | ( op[1] &  op[0] & less);

endmodule