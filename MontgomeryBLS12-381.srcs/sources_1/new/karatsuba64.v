//(* use_dsp = "yes" *)
module karatsuba64 #(
    parameter wI = 64,
    parameter wO = 2 * wI
)
(
    input ap_clk, ap_rst, 
    input ap_start, 
    input [wI-1:0] iX,
    input [wI-1:0] iY,
    output ap_done,
    output reg [wO-1:0] oO
);

localparam wI_pt = wI / 2;

reg [wI-1:0] X_reg;
reg [wI-1:0] Y_reg;

reg   [wI_pt-1:0] X_hi, X_lo;
reg   [wI_pt-1:0] Y_hi, Y_lo;

wire  [wI-1:0]    p1; //64bits
wire  [wI-1:0]    q1; //64bits
reg   [wI-1:0]    p2; //64bits
reg   [wI-1:0]    q2; //64bits
reg   [wI-1:0]    q3; //64bits
reg   [wI-1:0]    p3; //64bits
reg   [wI-1:0]    p4; //64bits
reg   [wI:0]      pq; //65bits
wire  [wI+1:0]    t1; //66bits
reg   [wI+1:0]    t2; //66bits
reg   [wI_pt:0]   r;  //33bits
reg   [wI_pt:0]   s;  //33bits
reg   [wI+1:0]    u;  //66bits
reg   [wI_pt+1:0] u2; //34bits
reg   [wI:0]      temp;  //65 bits

reg dly1 = 1'b0; reg dly2 = 1'b0;
reg dly3 = 1'b0; reg dly4 = 1'b0;
reg dly5 = 1'b0; reg dly6 = 1'b0;

wire kom1_done;
karatsuba32 kom1(ap_clk, ap_rst, dly2,
                      X_hi, Y_hi,
                      kom1_done,
                      p1);
                      
wire kom2_done;
karatsuba32 kom2(ap_clk, ap_rst, dly2,
                      X_lo, Y_lo,
                      kom2_done,
                      q1);
                      
//this one needs to be 33x33 instead of 32x32
//but we will make it 34x34 so that we split the inputs equaly
//and make use of the 17bit multiplier in a DSP 
wire kom3_done;
karatsuba32 #(.wI(34)) kom3(ap_clk, ap_rst, dly2,
                               {1'b0,r}, {1'b0,s},
                               kom3_done,
                               t1);

always@(posedge ap_clk) begin
    
    if(ap_rst) begin
        X_reg <= 0;
        Y_reg <= 0;
        dly1 <= 0; 
        dly2 <= 0;
        dly3 <= 0; 
        dly4 <= 0;
        dly5 <= 0;
        dly6 <= 0;
        r <= 0;
        s <= 0;
        X_hi <= 0;
        X_lo <= 0;
        Y_hi <= 0;
        Y_lo <= 0;
        p2 <= 0;
        q2 <= 0;
        p3 <= 0;
        q3 <= 0;
        p4 <= 0;
        t2 <= 0;
        u <= 0;
        u2 <= 0;
        temp <= 0;
    end
    else 
        if(ap_start) begin
           X_reg <= iX;
           Y_reg <= iY;
           dly1  <= 1'b1;
        end else dly1 <= 1'b0;
        
         {X_hi, X_lo} <= X_reg; 
         {Y_hi, Y_lo} <= Y_reg;
         r <= X_reg[wI-1:wI_pt] + X_reg[wI_pt-1:0];
         s <= Y_reg[wI-1:wI_pt] + Y_reg[wI_pt-1:0];
        
        //as all aditions are equal or smaller than 64 bits we can use the "+" operator directly
        //in order to let Vivado efficiently use the CARRY8 units for fast addition
        //third stage
        pq <= p1 + q1; //still a 64 bit addition
        t2 <= t1;
        {p2, q2} <= {p1, q1};
        
        //fourth stage
        u <= t2 - pq; //66bit subtraction
        {p3, q3} <= {p2, q2};
        
        //last operation
        //split into two stages in order to avoid a 128 bit addition
        temp <= q3 + {u[wI_pt-1:0], {wI_pt{1'b0}}};
        p4 <= p3;
        
        u2 <= u[wI+1 : wI_pt];
        oO <= {p4 + u2 + temp[wI], temp[wI-1:0]};
        
        //propagate ap_start to ap_done at last stage
        dly2  <= dly1;
        if(kom1_done & kom2_done & kom3_done)
             dly3 <= 1'b1;
        else dly3 <= 1'b0;
        dly4  <= dly3;
        dly5  <= dly4;
        dly6  <= dly5;
end

 //one input has arrived at last stage and can be read
 assign ap_done = dly6;
 

endmodule