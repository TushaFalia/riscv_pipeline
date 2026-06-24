//`include "mux.v"
`include "program_counter.v"
`include "instruction_memory.v"
//`include "adder1.v"

module fetch_cycle(clk, rst, pcsrc_e, instr_d, pc_d, pcplus4_d, pctarget_e );


input clk, rst, pcsrc_e;
input [31:0] pctarget_e; 
output [31:0] instr_d, pc_d, pcplus4_d;


wire [31:0] pc_f, pc_1f, pcplus4_f, instr_f;

// register of fetch stage 

reg [31:0] instr_f_reg, pc_f_reg, pc_4f_reg; 





mux mux (
         .in1(pcplus4_f), 
         .in2(pctarget_e), 
         .sel(pcsrc_e), 
         .out(pc_f)
         );


program_counter program_counter (
                                    .pc_nxt(pc_f), 
                                    .pc(pc_1f), 
                                    .clk(clk),
                                    .rst(rst)
                                    );


instruction_memory instruction_memory (
                                        .address(pc_1f), 
                                        .rst(rst), 
                                        .readdata(instr_f)
                                        );


adder1 adder1 (
                .pcplus4(pcplus4_f), 
                .in1(pc_1f), 
                .in2(32'd4)
                );



always @(posedge clk or negedge rst) begin

    if (rst==1'b0) begin
      instr_f_reg <= 32'h00000000;
      pc_f_reg  <= 32'h00000000;
      pc_4f_reg <= 32'h00000000;
    end

    else begin
        instr_f_reg <= instr_f;
        pc_f_reg <= pc_1f;
        pc_4f_reg <= pcplus4_f; 
    end
    
end


assign instr_d = (rst == 1'b0) ? 32'h00000000 : instr_f_reg;
assign pc_d = (rst == 1'b0) ? 32'h00000000 : pc_f_reg;
assign pcplus4_d = (rst == 1'b0) ? 32'h00000000 : pc_4f_reg;

endmodule 













