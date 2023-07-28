`timescale 100ps/100ps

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

reg   [wI_pt-1:0] X_hi, X_lo;
reg   [wI_pt-1:0] Y_hi, Y_lo;

wire   [wI-1:0]   p1;
wire   [wI-1:0]   q1;
reg   [wI-1:0]   p2;
reg   [wI-1:0]   q2;
wire   [wI+1:0]   t;
reg   [wI_pt:0]  r;
reg   [wI_pt:0]  s;
reg   [wI+1:0]   u;

reg dly1, dly2, dly3, dly4;

wire kom1_done;
karatsuba32 kom1(ap_clk, ap_rst, dly1,
                      X_hi, Y_hi,
                      kom1_done,
                      p1);
                      
wire kom2_done;
karatsuba32 kom2(ap_clk, ap_rst, dly1,
                      X_lo, Y_lo,
                      kom2_done,
                      q1);
                      
//this one needs to be 33x33 instead of 32x32
//but we will make it 34x34 so that we split the inputs equaly
//and make use of the 17bit multiplier in a DSP 
wire kom3_done;
karatsuba32 #(.wI(34)) kom3(ap_clk, ap_rst, dly1,
                               {1'b0,r}, {1'b0,s},
                               kom3_done,
                               t);

always@(posedge ap_clk) begin
    if(ap_rst) begin
        dly1 <= 0; 
        dly2 <= 0;
        dly3 <= 0;
        r <= 0;
        s <= 0;
        X_hi <= 0; 
        X_lo <= 0;
        Y_hi <= 0; 
        Y_lo <= 0;        
        p2 <= 0;
        q2 <= 0;
        u <= 0;
    end
    else begin
        
        //if we have data in our buffers start processing it
        //but only if output buffer is also almost not full
        //we use almost not full as we also need to take care of data that is already in the pipeline 
        if(ap_start) begin
            r <= iX[wI-1:wI_pt] + iX[wI_pt-1:0];
            s <= iY[wI-1:wI_pt] + iY[wI_pt-1:0];
            {X_hi, X_lo} <= iX;
            {Y_hi, Y_lo} <= iY;
        end   
        //second stage
        //implemented now through a new layer of KOM multipliers
        //this is the behaviour
        //p1 <= X_hi * Y_hi;    //first multiplier
        //q1 <= X_lo * Y_lo;    //second multiplier
        //t <= r * s;           //third multiplier
        
        //third stage
        p2 <= p1;
        q2 <= q1;
        u <= t - p1 - q1;
        
        //last stage
        oO <= {p2, 64'h0000_0000_0000_0000} + {u, 32'h0000_0000} + q2;
        
        //propagate ap_start to ap_done at last stage
        dly1 <= ap_start;
        dly2  <= kom1_done & kom2_done & kom3_done;
        dly3  <= dly2;    
    end
end

 //one input has arrived at last stage and can be read
 assign ap_done = dly3;

endmodule