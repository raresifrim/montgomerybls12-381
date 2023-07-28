`timescale 1ns / 1ps

module adder_tb();
    
    parameter CLK_PERIOD = 10;
    
    reg clk, cin, ap_start;
    reg [63:0] a, b;
    wire [63:0] out;
    wire cout;
    wire ap_done;
    
    integer i;
    
    always #(CLK_PERIOD/2) clk = ~clk;
    
    initial begin
        #0 clk = 0; cin = 0; ap_start=0;
        
        for(i = 100; i < 200; i=i+1) begin
            #(CLK_PERIOD) ap_start = 1; a = i; b= i+1; 
        end
        ap_start = 0;
        #(CLK_PERIOD*10) $finish;
    end
    
    adder#(.width(64)) adder_inst(
    .clk_i(clk),
    .cin_i(cin),
    .ap_start(ap_start),
    .a_i(a), 
    .b_i(b),
    .out_o(out),
    .cout_o(cout),
    .ap_done(ap_done)
);

endmodule