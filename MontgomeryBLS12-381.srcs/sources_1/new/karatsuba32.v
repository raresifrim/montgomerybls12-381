//we need to define karatsuba_multiplier again for 32x32
//if we instantiated the main module directly for 32x32
//it would be recursively called until last bit 
//and we want the 16x16 multiplication to be implemented with DSPs directly
//(* use_dsp = "yes" *)
module karatsuba32 #(
    parameter wI = 32,
    parameter wO = 2 * wI
)
(
    input ap_clk, ap_rst, ap_start,
    input   [wI-1:0]    iX,
    input   [wI-1:0]    iY,
    output ap_done,
    output reg [wO-1:0] oO
);

localparam wI_pt = wI / 2;

reg [wI-1:0] X_reg;
reg [wI-1:0] Y_reg;

reg   [wI_pt-1:0] X_hi, X_lo;
reg   [wI_pt-1:0] Y_hi, Y_lo;

reg   [wI-1:0]   p1; //32bits
reg   [wI-1:0]   q1; //32bits
reg   [wI-1:0]   p2; //32bits
reg   [wI-1:0]   q2; //32bits
reg   [wI:0]     pq; //64bits
reg   [wO-1:0]   pq2; //64bits
reg   [wI+1:0]   t1; //34bits
reg   [wI+1:0]   t2; //34bits
reg   [wI_pt:0]  r;  //17bits
reg   [wI_pt:0]  s;  //17bits
reg   [wI+1:0]   u;  //34bits

reg       dly1, dly2, dly3, dly4, dly5, dly6;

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
        p1 <= 0;
        q1 <= 0;
        p2 <= 0;
        q1 <= 0;
        t1 <= 0;
        t2 <= 0;
    end
    else begin
        if(ap_start) begin
           //if ap_start=1 => start next transaction and read inputs
           X_reg <= iX;
           Y_reg <= iY;
           dly1 <= 1'b1;
        end else dly1 <= 1'b0;
                
        //first stage
        {X_hi, X_lo} <= X_reg; 
        {Y_hi, Y_lo} <= Y_reg;
        r <= X_reg[wI-1:wI_pt] + X_reg[wI_pt-1:0];
        s <= Y_reg[wI-1:wI_pt] + Y_reg[wI_pt-1:0];
           
        //second stage
        //we rely on DSPs to calculate these 16x16 or 17x17 multiplications in one cycle
        p1 <= X_hi * Y_hi; //first multiplier
        q1 <= X_lo * Y_lo; //second multiplier
        t1 <= r * s;
        
        //as all aditions are equal or smaller than 64 bits we can use the "+" operator directly
        //in order to let Vivado efficiently use the CARRY8 units for fast addition
        //third stage
        pq <= p1 + q1;
        t2 <= t1;
        p2 <= p1;
        q2 <= q1;
        
        //fourth stage
        u <= t2 - pq;
        pq2 <= {p2, q2};
        
        //last stage
        oO <= pq2 + {u, {wI_pt{1'b0}}};
        
        //propagate ap_start to ap_done at last stage
        dly2  <= dly1;
        dly3  <= dly2;
        dly4  <= dly3;
        dly5  <= dly4;
        dly6  <= dly5; 
    end
end

 //one input has arrived at last stage and can be read
 assign ap_done = dly6;

endmodule