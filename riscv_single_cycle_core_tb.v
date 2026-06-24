module riscv_single_cycle_core_tb ();
    
    reg clk=1'b1,rst;

    riscv_single_cycle_core dut (
                                .clk(clk),
                                .rst(rst)
    );

    initial begin
        $dumpfile("riscv_single_cycle_core.vcd");
        $dumpvars(0, riscv_single_cycle_core_tb );
    end

    always 
    begin
        clk = ~ clk;
        #50;  
        
    end
    
    initial
    begin
        rst <= 1'b0;
        #100;

        rst <=1'b1;
        #1000;
        $finish;
    end
endmodule