`timescale 100ps/100ps

(* use_dsp = "no" *)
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
    output [wO-1:0] oO
);

localparam wI_pt = wI / 2;

wire   [wI_pt-1:0] X_hi, X_lo;
wire   [wI_pt-1:0] Y_hi, Y_lo;

wire   [wI-1:0]   p1;
wire   [wI-1:0]   q1;
wire   [wI+1:0]   t1;
wire   [wI+1:0]   t2;
wire   [wI_pt:0]  r;
wire   [wI_pt:0]  s;
wire   [wI+1:0]   u;

wire r_done;
adder # (.width(wI_pt)) r_adder(
    ap_clk,
    ap_start,
    1'b0,
    iX[wI-1:wI_pt],
    iX[wI_pt-1:0],
    r,
    r_done
);

wire s_done;
adder # (.width(wI_pt)) s_adder(
    ap_clk,
    ap_start,
    1'b0,
    iY[wI-1:wI_pt],
    iY[wI_pt-1:0],
    s,
    s_done
);


pipeline #(.width(wI), .length(2)) ix_pipe (
    ap_clk,
    iX,
    {X_hi, X_lo}
);

pipeline #(.width(wI), .length(2)) iy_pipe (
    ap_clk,
    iY,
    {Y_hi, Y_lo}
);

wire kom1_done;
karatsuba32 kom1(ap_clk, ap_rst, s_done & r_done,
                      X_hi, Y_hi,
                      kom1_done,
                      p1);
                      
wire kom2_done;
karatsuba32 kom2(ap_clk, ap_rst, s_done & r_done,
                      X_lo, Y_lo,
                      kom2_done,
                      q1);
                      
//this one needs to be 33x33 instead of 32x32
//but we will make it 34x34 so that we split the inputs equaly
//and make use of the 17bit multiplier in a DSP 
wire kom3_done;
karatsuba32 #(.wI(34)) kom3(ap_clk, ap_rst, s_done & r_done,
                               {1'b0,r}, {1'b0,s},
                               kom3_done,
                               t1);

//we need it signed as we will use it as -pq in an adder
wire  signed [79:0] pq;
wire pq_done;

adder # (.width(80)) pq_adder(
    ap_clk,
    kom1_done & kom2_done & kom3_done,
    1'b0,
    {{80{1'b0}},p1},
    {{80{1'b0}},q1},
    pq,
    pq_done
);

pipeline #(.width(wI+2), .length(5)) t1_pipe (
    ap_clk,
    t1,
    t2
);

//instead of u <= t1 - p1 - q1 we write u as u <= t2 - pq where pq is p1 + q1
wire u_done;
adder # (.width(80)) u_adder(
    ap_clk,
    pq_done,
    1'b0,
    {{80{1'b0}},t2},
    -pq,
    u,
    u_done
);


wire  [127:0] pq2;
pipeline #(.width(128), .length(10)) pq_pipe (
    ap_clk,
    {p1,q1},
    pq2
);

wire oO_done;
wire [128:0] result;
adder # (.width(128)) oO_adder(
    ap_clk,
    u_done,
    1'b0,
    pq2,
    {{128{1'b0}},{u, 32'h0000_0000}}, //we rely on Vivado to extend u to 128 bit correctly
    result,
    oO_done
);

 assign ap_done = oO_done;
 assign oO = result[wO-1:0];
 

endmodule