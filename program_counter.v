module program_counter (pc_nxt, pc, clk,rst);

input [31:0] pc_nxt;
input rst, clk;

output reg [31:0] pc; 


always @(posedge clk) begin

    if (rst == 1'b0) begin

        pc <= 32'h00000000;
    end

    else begin
        pc <= pc_nxt;
    end
    
end

endmodule