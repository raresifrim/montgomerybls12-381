//we need to define karatsuba_multiplier again for 32x32
//if we instantiated the main module directly for 32x32
//it would be recursively called until last bit 
//and we want the 16x16 multiplication to be implemented with DSPs directly
(* use_dsp = "yes" *)
module karatsuba32 #(
    parameter wI = 32,
    parameter wO = 2 * wI
)
(
    input ap_clk, ap_rst, ap_start,
    input   [wI-1:0]    iX,
    input   [wI-1:0]    iY,
    output ap_done,
    output [wO-1:0] oO
);

localparam wI_pt = wI / 2;

reg   [wI_pt-1:0] X_hi, X_lo;
reg   [wI_pt-1:0] Y_hi, Y_lo;

reg   [wI-1:0]   p1; //32bits
reg   [wI-1:0]   q1; //32bits
reg   [wI+1:0]   t1; //34bits
wire  [wI+1:0]   t2; //34bits
reg   [wI_pt:0]  r;  //17bits
reg   [wI_pt:0]  s;  //17bits
wire  [wI+1:0]   u;  //34bits

reg       dly1 = 1'b0, dly2 = 1'b0;

//we need it signed as we will use it as -pq in an adder
wire  signed [48:0] pq;
wire pq_done;

//we use a 48 bit adder because this karatsuba adder will be used for both 32 and 34 bit inputs
//so we extend the inputs to 48 bit to synchronize both cases with a penalty of one extra cycle for the 32 bit case
adder # (.width(48)) pq_adder(
    ap_clk,
    dly2,
    1'b0,
    {{48{1'b0}},p1}, //we will let verilog take care of extending p and q to 48bits correctly
    {{48{1'b0}},q1},
    pq,
    pq_done
);

wire  [2*wI-1:0] pq2;
//we propagate t1 along with the pq_adder which takes 3 cycles
//as we need to calculate u as u <= t1 - p1 - q1
pipeline #(.width(wI+2), .length(3)) t1_pipe (
    ap_clk,
    t1,
    t2
);

pipeline #(.width(2*wI), .length(6)) pq_pipe (
    ap_clk,
    {p1, q1},
    pq2
);

//instead of u <= t1 - p1 - q1 we write u as u <= t2 - pq where pq is p1 + q1
//we use a 48 bit adder to accomodate both 32x32 and 34x34 karatsuba multipliers 
wire u_done;
adder # (.width(48)) u_adder(
    ap_clk,
    pq_done,
    1'b0,
    {{48{1'b0}},t2},
    -pq,
    u,
    u_done
);

wire oO_done;
wire [79:0] result;
//we use a 80 bit adder to accomodate both 32x32 and 34x34 karatsuba multipliers 
adder # (.width(80)) oO_adder(
    ap_clk,
    u_done,
    1'b0,
    {{80{1'b0}},pq2}, //here we rely on Vivado to extend pq to 80 bit correctly
    {{80{1'b0}},{u, {wI_pt{1'b0}}}},
    result,
    oO_done
);


always@(posedge ap_clk) begin
    if(ap_rst) begin
        dly1 <= 0; 
        dly2 <= 0;
        r <= 0;
        s <= 0;
        X_hi <= 0;
        X_lo <= 0;
        Y_hi <= 0;
        Y_lo <= 0;
        p1 <= 0;
        q1 <= 0;
        t1 <= 0;
    end
    else begin
        if(ap_start) begin
            //if ap_start=1 => start next transaction and read inputs
            //first stage
            //here we can use addition operation directly as it will be a 16/17bit addition in our case
            //and we can afford the delay for our desired frequency and latency
            r <= iX[wI-1:wI_pt] + iX[wI_pt-1:0];
            s <= iY[wI-1:wI_pt] + iY[wI_pt-1:0];
            {X_hi, X_lo} <= iX;
            {Y_hi, Y_lo} <= iY;
        end        
        
           
        //second stage
        //we rely on DSPs to calculate these 16x16 or 17x17 multiplications in one cycle
        p1 <= X_hi * Y_hi; //first multiplier
        q1 <= X_lo * Y_lo; //second multiplier
        t1 <= r * s;
        
        //third stage
        //p2 <= p1;
        //q2 <= q1;
        
        //split u <= t1 - p1 - q1 in two stages using 48 bit adders 
        //pq <= p1 + q1;
        //u <= t1 - pq;
        
        //last stage
        //we split this final addition in multiple 16 bit additions
        //oO <= {p2, {wI{1'b0}}} + {u, {wI_pt{1'b0}}} + q2;
        
        //propagate ap_start to ap_done at last stage
        dly1  <= ap_start;
        dly2  <= dly1;
    end
end

 //one input has arrived at last stage and can be read
 assign ap_done = oO_done;
 assign oO = result[wO-1:0];

endmodule