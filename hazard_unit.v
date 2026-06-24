module hazard_unit(rst,regwrite_m,regwrite_w,rd_m,rd_w,rs1e,rs2e,forward_a_e, forward_b_e);

input rst,regwrite_m,regwrite_w; 
input [4:0] rd_m,rd_w, rs1e,rs2e;
output [1:0] forward_a_e, forward_b_e; 


assign forward_a_e = (rst == 1'b0) ? 2'b00 :  ((regwrite_m == 1'b1) & (rd_m != 5'h00) & (rd_m == rs1e) ) ?  2'b10 : 
                                              ((regwrite_w == 1'b1) & (rd_w != 5'h00) & (rd_w == rs1e) ) ?  2'b01 : 2'b00;


assign forward_b_e = (rst == 1'b0) ? 2'b00 :  ((regwrite_m == 1'b1) & (rd_m != 5'h00) & (rd_m == rs2e) ) ?  2'b10 : 
                                              ((regwrite_w == 1'b1) & (rd_w != 5'h00) & (rd_w == rs2e) ) ?  2'b01 : 2'b00;



endmodule 