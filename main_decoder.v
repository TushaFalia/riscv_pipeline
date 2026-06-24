
module main_decoder(opcode,  resultsrc, memwrite, alusrc,immsrc, regwrite, aluop,branch);

input [6:0] opcode;
//input zero; 

output  regwrite, alusrc, memwrite, resultsrc,branch;  // pcsrc,
output [1:0] immsrc, aluop;


//wire branch; 


// all don't care is taken as zero/0 

assign regwrite = ((opcode == 7'b0000011) | (opcode == 7'b0110011) | (opcode == 7'b0010011)) ? 1'b1 : 1'b0;

assign memwrite = (opcode == 7'b0100011) ? 1'b1 : 1'b0; 

assign resultsrc = (opcode == 7'b0000011) ? 1'b1 : 1'b0; 

assign alusrc = ((opcode == 7'b0000011) | (opcode == 7'b0100011) | (opcode == 7'b0010011)) ? 1'b1 : 1'b0;

assign branch = (opcode == 7'b1100011)  ? 1'b1 : 1'b0;

assign immsrc = (opcode == 7'b0100011) ? 2'b01 : (opcode == 7'b1100011) ? 2'b10 : 2'b00;

assign aluop = (opcode == 7'b0110011) ? 2'b10 : (opcode == 7'b1100011) ? 2'b01 : 2'b00;

//assign pcsrc = zero & branch; 



endmodule





















