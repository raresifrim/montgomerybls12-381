module carry_save_adder
  #(parameter WIDTH = 64)
  (
   input [WIDTH-1:0] i_add1,
   input [WIDTH-1:0] i_add2,
   input [WIDTH-1:0] i_add3,
   output [WIDTH:0]  o_result
   );
     
  wire [WIDTH-1:0]     w_C;
  wire [WIDTH-1:0]   w_SUM;
 
  // Create the Full Adders
  genvar             ii;
  generate
    for (ii=0; ii<WIDTH; ii=ii+1) 
      begin
        full_adder full_adder_inst
            ( 
              .i_bit1(i_add1[ii]),
              .i_bit2(i_add2[ii]),
              .i_carry(i_add3[ii]),
              .o_sum(w_SUM[ii]),
              .o_carry(w_C[ii])
            );
      end
  endgenerate
 
  //send partial sum and shift-carry to a cla for final result addition
  assign o_result = {1'b0, w_SUM} + {w_C, 1'b0};
  
endmodule // carry_save_adder

module full_adder 
  (
   i_bit1,
   i_bit2,
   i_carry,
   o_sum,
   o_carry
   );
 
  input  i_bit1;
  input  i_bit2;
  input  i_carry;
  output o_sum;
  output o_carry;
 
  assign {o_carry, o_sum} = i_bit1 + i_bit2 + i_carry; 
 
  //assign o_sum   = i_bit1 ^ i_bit2 ^ i_carry;
  //assign o_carry = ((i_bit1 ^ i_bit2) & i_carry) | (i_bit1 & i_bit2);
  
endmodule // full_adder