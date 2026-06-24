module adder1(pcplus4, in1, in2);

input [31:0] in1, in2;
output [31:0] pcplus4; 


assign pcplus4 = in1 + in2; // in2 will be always a constant number 4


endmodule 