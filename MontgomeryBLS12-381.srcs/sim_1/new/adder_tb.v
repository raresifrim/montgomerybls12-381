`timescale 1ns / 1ps

module adder_tb();
    
    parameter CLK_PERIOD = 10;
    
    reg clk, cin, ap_start;
    reg [31:0] a, b;
    wire [32:0] out;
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
    
    adder#(.width(32)) adder_inst(
    .clk_i(clk),
    .cin_i(cin),
    .ap_start(ap_start),
    .a_i(a), 
    .b_i(b),
    .out_o(out),
    .ap_done(ap_done)
);

endmodule


module cla_tb();
    
    reg [63:0] a, b;
    wire [64:0] out;
    
    integer i;
    
    
    initial begin
        
        for(i = 100; i < 200; i=i+1) begin
            #(10) a = i; b= i+1; 
        end
       
    end
    
    carry_lookahead_adder adder_inst(
        a,
        b,
        out
    );

endmodule

module csa_tb();
    
    reg [63:0] a, b, c;
    wire [64:0] out;
    
    integer i;
    
    
    initial begin
        
        for(i = 100; i < 200; i=i+1) begin
            #(10) a = i; b= i+1; c=i+2; 
        end
       
    end
    
    carry_save_adder adder_inst(
        a,
        b,
        c,
        out
    );

endmodule