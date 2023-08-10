`timescale 1ns / 1ps

module madd24_tb();

    reg clk, ce, sclr;
    
    reg [23:0] A;
    reg [23:0] B;
    reg [23:0] C;
    wire [47:0] P;
    
    madd24 DUT (clk, ce, sclr,   
                A, B, C,
                P);
   
    reg [47:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; A = 24'h341746; B = 24'hAF6005; C = 24'h0;
    result_gold = A*B + C;
    #10 A = 24'h341746; B = 24'hAF6005; C = 24'h341746;
    result_gold = A*B + C;
    #10 A = 24'h341746; B = 24'h29E427; C = 24'h1f341c;
    result_gold = A*B + C;
    #100 $finish;
   end

endmodule


module mult384x24_tb();

   reg clk;
   reg ce;
   reg sclr;
   reg  [383:0] a;
   reg  [23:0]  b;
   reg  [383:0] c;
   wire [407:0] result;
    
    mult384x24  DUT (clk, ce, sclr,   
                     a, b, c,
                     result);
   
   wire [407:0] result_gold;
   assign result_gold = a*b + c;
   
   always #5 clk = ~clk; 
   
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1;
         a = 384'hFF962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 24'hEFD987; c = 384'hABC123;
    #200 a = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 24'h341746; 
         c = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    //#10 A = 35'd12; B = 27'd25; C = 48'd27;
    #500 $finish;
   end

endmodule
