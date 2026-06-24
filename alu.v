
module alu(in1, in2, alucontrol, alu_out, o, c, n, z);


input [31:0] in1, in2;
input [2:0] alucontrol;

output [31:0] alu_out;
output o,c,n,z; 


wire [31:0] not_in2;
wire [31:0] mux1_out;
wire [31:0] sum;
wire [31:0] in1andin2;
wire [31:0] in1orin2;
wire cout;
wire [31:0] slt;  // for zero extension 
//wire [31:0] mux2_out;
 
assign not_in2 = ~in2;
assign  mux1_out = (alucontrol[0] == 1'b0 ) ? in2 : not_in2;
assign {cout,sum} = in1 + mux1_out + alucontrol [0];
assign in1andin2 = in1 & in2;
assign in1orin2 = in1 | in2;
assign slt = {31'b0000000000000000000000000000000, sum[31]}; // For zero extention check the merl dsu pDF

assign alu_out = (alucontrol[2:0] == 3'b000) ? sum : 
                  (alucontrol[2:0] == 3'b001) ? sum :
                  (alucontrol[2:0] == 3'b010) ? in1andin2 : 
                  (alucontrol[2:0] == 3'b011) ? in1orin2  :
                  (alucontrol[2:0] == 3'b101) ? slt : 32'h00000000; 


assign z = &(~alu_out); // Zero Flag to check result is zero or not 

assign n = alu_out[31]; // checking negative or not if msb 1 then output is negative if 0 then its positive 

assign c = cout & (~alucontrol[1]); // carry flag for logic check the merl dsu pDF

assign o = (in1[31] ^ sum [31]) & (~alucontrol[1]) & (~(in1[31] ^ in2[31] ^ (alucontrol[0])));  // over flow flag for logic check the merl dsu pDF


endmodule