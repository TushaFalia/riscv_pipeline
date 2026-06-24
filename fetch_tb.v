//`include "fetch_cycle.v"
module fetch_tb();

reg clk, rst, pcsrc_e;
reg [31:0] pctarget_e; 
wire [31:0] instr_d, pc_d, pcplus4_d;

fetch_cycle dut (
                    .clk(clk), 
                    .rst(rst), 
                    .pcsrc_e(pcsrc_e), 
                    .instr_d(instr_d), 
                    .pc_d(pc_d), 
                    .pcplus4_d(pcplus4_d), 
                    .pctarget_e(pctarget_e) 
                    );


initial begin
  clk = 1'b0;
  forever #50 clk = ~clk;
end

initial begin
    rst <= 1'b0;
    #200;
    rst <= 1'b1;
    pcsrc_e <= 1'b0;
    pctarget_e <= 32'h00000000; 
    #500;
    $finish;
end

initial begin
    $dumpfile("fetch_tb.vcd");
    $dumpvars(0, fetch_tb);
end



endmodule