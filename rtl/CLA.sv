// Code your design here
module CLA(g0, p0, g1, p1, g2, p2, g3, p3, cin, C1, C2, C3, C4, G, P);
input g0, p0, g1, p1, g2, p2, g3, p3; // generate and propogate signals
input cin; // Carry-in input
output C1, C2, C3, C4; // carry bits computed by the CLA
output G, P; // block generate and block propogate to be used by CLAs at a higher level
  
assign C1 = g0 | (p0 & cin);
  
assign C2 = g1 | (p1 & g0) | (p1 & p0 & cin);
  
assign C3 = g2 | (p2 & g1) | (p1 & p2 & g0) | (p2 & p1 & p0 & cin);
  
assign C4 = g3 | (p3 & g2) | (p3 & p2 & g1) | (p3 & p2 & p1 & g0) | (p3 & p2 & p1 & p0 & cin);
  
assign G = g3 | (p3 & g2) | (p3 & p2 & g1) | (p3 & p2 & p1 & g0);
  
assign P = p3 & p2 & p1 & p0;

endmodule  