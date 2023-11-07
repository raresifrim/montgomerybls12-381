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


module maddcarry24_tb();

    reg clk, ce, sclr, ap_start;
    
    reg [23:0] A;
    reg [23:0] B;
    reg [23:0] C;
    reg [23:0] CARRY;
    wire [23:0] P;
    wire ap_done;
    
    maddcarry24  DUT (clk, ce, sclr,   
                      ap_start,
                      A, B, C,
                      P, ap_done);
   
    reg [23:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce = 0; sclr = 1; ap_start = 0; result_gold = 0; CARRY = 0; 
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; ap_start = 1; A = 24'hABC746; B = 24'hAF6005; C = 24'h0;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 24'h341746; B = 24'hAF6005;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 24'h341746; B = 24'h29E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0; CARRY = 0;
    #20 ap_start = 1; A = 24'h341746; B = 24'hAF6005; C = 24'h1234_5678;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 24'h341746; B = 24'hAF6005;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 24'h341746; B = 24'h29E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0;
    #100 $finish;
   end

endmodule


module mult384x24_tb();

   reg clk;
   reg ce;
   reg sclr;
   reg  [383:0] a;
   reg  [23:0]  b;
   reg  [407:0] c;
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
         b = 24'hEFD987; 
         c = 408'h1233411988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    #200 a = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 24'h341746; 
         c = 408'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    //#10 A = 35'd12; B = 27'd25; C = 48'd27;
    #500 $finish;
   end

endmodule


module mult32x32_tb();

    reg clk, ce, sclr;
    
    reg [31:0] A;
    reg [31:0] B;
    wire [63:0] P;
    
    mult32x32 DUT (clk, ce, sclr,   
                   A, B,
                   P);
   
    reg [63:0] result_gold;
   
    always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; A = 32'h1234_1746; B = 32'hBAF7_6005;
    result_gold = A*B;
    #10 A = 32'h3417_46AB; B = 32'hAF60_5746;
    result_gold = A*B;
    #10 A = 32'h41c3_4174; B = 32'h9E42_71f3;
    result_gold = A*B;
    #100 $finish;
   end

endmodule


module madd32_tb();

    reg clk, ce, sclr;
    
    reg [31:0] A;
    reg [31:0] B;
    reg [31:0] C;
    wire [63:0] P;
    
    madd32 DUT (clk, ce, sclr,   
                A, B, C,
                P);
   
    reg [63:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; A = 32'h1234_1746; B = 32'hBCAF_6005; C = 32'h0;
    result_gold = A*B + C;
    #10 A = 32'h4567_1746; B = 32'hAF60_0598; C = 32'hABCD_7468;
    result_gold = A*B + C;
    #10 A = 32'hCD34_1746; B = 32'hFE29_E427; C = 32'hA1f3_41cB;
    result_gold = A*B + C;
    #10 A = 32'hCD34_1746; B = 32'hFE29_E427; C = 32'hFFFF_FFFF;
    result_gold = A*B + C;
    #10 A = 32'hFFFF_FFFF; B = 32'hFFFF_FFFF; C = 32'hFFFF_FFFF;
    result_gold = A*B + C;
    #100 $finish;
   end

endmodule



module mult384x32_tb();

   reg clk;
   reg ce;
   reg sclr;
   reg  [383:0] a;
   reg  [31:0]  b;
   reg  [415:0] c;
   wire [415:0] result;
    
    mult384x32  DUT (clk, ce, sclr,   
                     a, b, c,
                     result);
   
   wire [415:0] result_gold;
   assign result_gold = a*b + c;
   
   always #5 clk = ~clk; 
   
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1;
         a = 384'hFF962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 32'hABEF_D987; 
         c = 416'hBC1233411988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    #200 a = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 32'h1234_1746; 
         c = 416'hBC1233411988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    #200 $finish;
   end

endmodule


module maddcarry32_tb();

    reg clk, ce, sclr, ap_start;
    
    reg [31:0] A;
    reg [31:0] B;
    reg [31:0] C;
    reg [31:0] CARRY;
    wire [31:0] P;
    wire ap_done;
    
    maddcarry32  DUT (clk, ce, sclr,   
                      ap_start,
                      A, B, C,
                      P, ap_done);
   
    reg [31:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce = 0; sclr = 1; ap_start = 0; result_gold = 0; CARRY = 0; 
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; ap_start = 1; A = 32'h12AB_C746; B = 32'h10AF_6005; C = 32'h0;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 32'h341A_B746; B = 32'hCADF_6005;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 32'hA3B4_1746; B = 32'hD29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0; CARRY = 0;
    #20 ap_start = 1; A = 32'hA3D4_1746; B = 32'h12AF_6005; C = 32'h1234_5678;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 32'h3A41_B746; B = 32'hDCAF_6005;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 32'hB34A_1746; B = 32'hE29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0;
    #100 $finish;
   end

endmodule


module mult64x64_tb();

    reg clk, ce, sclr;
    
    reg [63:0] A;
    reg [63:0] B;
    wire [127:0] P;
    
    mult64x64 DUT (clk, ce, sclr,   
                   A, B,
                   P);
                 
   
    reg [127:0] result_gold;
   
   always #5 clk = ~clk; 
    
   initial begin
    #0 clk = 1; ce=0; sclr=1; A = 64'h1234_1746_1234_1746; B = 64'hBAF7_6005_BAF7_6005;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1;
    result_gold = A*B;
    #10 A = 64'h1234_5678_3417_46AB; B = 64'hABCD_9876_AF60_5746;
    result_gold = A*B;
    #10 A = 64'hAC3F_BD4E_41c3_4174; B = 64'h87EA_AC64_9E42_71f3;
    result_gold = A*B;
    #200 $finish;
   end

endmodule



module madd64_tb();

    reg clk, ce, sclr;
    
    reg [63:0] A;
    reg [63:0] B;
    reg [63:0] C;
    wire [127:0] P;
    
    madd64 DUT (clk, ce, sclr,   
                A, B, C,
                P);
   
    reg [127:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 1; ce=0; sclr=1; A = 64'h0; B = 64'h0; C = 64'h0;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1; A = 64'h1234_1746_1234_1746; B = 64'hBAF7_6005_BAF7_6005; C = 64'hFFFF_FFFF_FFFF_FFFF;
    result_gold = A*B + C;
    #10 A = 64'h1234_5678_3417_46AB; B = 64'hABCD_9876_AF60_5746; C = 64'h1012_1314_ABCD_7468;
    result_gold = A*B + C;
    #10 A = 64'hAC3F_BD4E_41c3_4174; B = 64'h87EA_AC64_9E42_71f3; C = 64'hFFFF_FFFF_FFFF_FFFF;
    result_gold = A*B + C;
    #10 A = 64'hFFFF_FFFF_FFFF_FFFF; B = 64'hFFFF_FFFF_FFFF_FFFF; C = 64'hFFFF_FFFF_FFFF_FFFF;
    result_gold = A*B + C;
    #10 A = 64'hb9fe_ffff_ffff_aaab; B = 64'hb9fe_ffff_ffff_aaab; C = 64'hb9fe_ffff_ffff_aaab;
    result_gold = A*B + C;
    #10 A = 64'h89f3fffcfffcfffd; B = 64'hb9fe_ffff_ffff_aaab; C = 64'hb9fe_ffff_ffff_aaab;
    result_gold = A*B + C;
    #10 A = 64'h89f3fffcfffcfffd; B = 64'h89f3fffcfffcfffd; C = 64'hb9fe_ffff_ffff_aaab;
    result_gold = A*B + C;
    #200 $finish;
   end

endmodule


module mult384x64_tb();

   reg clk;
   reg ce;
   reg sclr;
   reg  [383:0] a;
   reg  [63:0]  b;
   reg  [447:0] c;
   wire [447:0] result;
    
    mult384x64  DUT (clk, ce, sclr,   
                     a, b, c,
                     result);
   
   wire [447:0] result_gold;
   assign result_gold = a*b + c;
   
   always #5 clk = ~clk; 
   
   initial begin
    #0 clk = 0; ce=0; sclr=1;
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1;
         a = 384'hFF962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 64'hABEF_D987_1234_1746; 
         c = 448'hAABD70123BC1233411988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    #300 a = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
         b = 64'h1234_1746_ABEF_D987; 
         c = 448'hAABD70123BC1233411988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    #300 $finish;
   end

endmodule


module maddcarry64_tb();

    reg clk, ce, sclr, ap_start;
    
    reg [63:0] A;
    reg [63:0] B;
    reg [63:0] C;
    reg [63:0] CARRY;
    wire [63:0] P;
    wire ap_done;
    
    maddcarry64  DUT (clk, ce, sclr,   
                      ap_start,
                      A, B, C,
                      P, ap_done);
   
    reg [63:0] result_gold;
   
   always #5 clk = ~clk; 
            
   initial begin
    #0 clk = 0; ce = 0; sclr = 1; A = 64'h0; B = 64'h0; C = 64'h0; ap_start = 0; result_gold = 0; CARRY = 0; 
    //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
    #110 sclr = 0; ce = 1;
    #20 ap_start = 1; A = 64'hF2AB_C746_12AB_C746; B = 64'hF0AF_6005_10AF_6005; C = 64'h0;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hF41A_B746_341A_B746; B = 64'hCADF_9879_CADF_A99B;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hA3B4_1746_A3B4_1746; B = 64'hD29F_E427_D29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hA3B4_1746_A3B4_1746; B = 64'hD29F_E427_D29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0; CARRY = 0;
    #20 ap_start = 1; A = 64'hA3D4_1746_A3D4_1746; B = 64'hF2AF_6005_12AF_6005; C = 64'h9657_EFFD_FDEF_FFFE;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hFA41_B746_3A41_B746; B = 64'hCADF_9879_CADF_A99B;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hF34A_1746_B34A_1746; B = 64'hE29F_E427_E29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 A = 64'hF34A_1746_B34A_1746; B = 64'hE29F_E427_E29F_E427;
    {CARRY, result_gold} = A*B + C + CARRY;
    #10 ap_start = 0;
    #250 $finish;
   end

endmodule