//we need to define karatsuba_multiplier again for 32x32
//if we instantiated the main module directly for 32x32
//it would be recursively called until last bit 
//and we want the 16x16 multiplication to be implemented with DSPs directly
module karatsuba32 #(
    parameter wI = 32,
    parameter wO = 2 * wI
)
(
    input ap_clk, ap_rst, ap_start,
    input   [wI-1:0]    iX,
    input   [wI-1:0]    iY,
    output ap_done,
    output reg [wO-1:0]    oO
);

localparam wI_pt = wI / 2;

reg   [wI-1:0]    X_reg, Y_reg;
reg   [wI_pt-1:0] X_hi, X_lo;
reg   [wI_pt-1:0] Y_hi, Y_lo;

reg   [wI-1:0]   p1;
reg   [wI-1:0]   q1;
reg   [wI-1:0]   p2;
reg   [wI-1:0]   q2;
reg   [wI+1:0]   t;
reg   [wI_pt:0]  r;
reg   [wI_pt:0]  s;
reg   [wI+1:0]   u;

reg       dly1, dly2, dly3, dly4;

//wire add16_1_done, add16_2_done;
//adder#(.width(wI_pt)) adder_inst16_1 
//(
//    .clk_i(ap_clk),
//    .cin_i(1'b0),
//    .ap_start(ap_start),
//    .a_i(iX[wI-1:wI_pt]), 
//    .b_i(iX[wI_pt-1:0]),
//    .out_o(r[wI_pt-1:0]),
//    .cout_o(r[wI_pt]),
//    .ap_done(add16_1_done)
//);
//
//adder#(.width(16)) adder_inst16_2 
//(
//    .clk_i(ap_clk),
//    .cin_i(1'b0),
//    .ap_start(ap_start),
//    .a_i(iY[wI-1:wI_pt]), 
//    .b_i(iY[wI_pt-1:0]),
//    .out_o(s[wI_pt-1:0]),
//    .cout_o(s[wI_pt]),
//    .ap_done(add16_2_done)
//);

always@(posedge ap_clk) begin
    if(ap_rst) begin
        oO <= 0; 
        dly1 <= 0; 
        dly2 <= 0;
        dly3 <= 0;
        dly4 <= 0;
        X_reg <= 0;
        Y_reg <= 0;
    end
    else begin
        if(ap_start) begin
            //if ap_start=1 => start next transaction and read inputs
            //first stage
            r <= iX[wI-1:wI_pt] + iX[wI_pt-1:0];
            s <= iY[wI-1:wI_pt] + iY[wI_pt-1:0];
            {X_hi, X_lo} <= iX;
            {Y_hi, Y_lo} <= iY;
        end        
        
//        //second stage
//        //we wait for the adders to finish
//        {X_hi, X_lo} <= X_reg;
//        {Y_hi, Y_lo} <= Y_reg;
//        
        //second stage
        //we rely on DSPs to calculate these 16x16 or 17x17 multiplications in one cycle
        p1 <= X_hi * Y_hi; //first multiplier
        q1 <= X_lo * Y_lo; //second multiplier
        t <= r * s;
        
        //third stage
        p2 <= p1;
        q2 <= q1;
        u <= t - p1 - q1;
        
        //last stage
        //TODO: implement adder that uses DSPs
        oO <= {p2, {wI{1'b0}}} + {u, {wI_pt{1'b0}}} + q2;
        
        //propagate ap_start to ap_done at last stage
        dly1  <= ap_start;
        dly2  <= dly1;
        dly3  <= dly2;
        dly4  <= dly3;  
    end
end

 //one input has arrived at last stage and can be read
 assign ap_done = dly4;

endmodule