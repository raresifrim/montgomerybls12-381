//processes the 384bit inputs as 24bit words in a digit-parallel manner
//using a parallel DSP Multiplier for the partial products, the FSM is sending a row of 24bit words
//afterwards the partial products are processed by a series of cascaded DSPs that act as adders
//the processing is done by the mult384x24 module which performs the Multiply and Add operations on DSPs only
//total latency is of 497 cycles and maximum frequency achieved with HLS wrapper is 490 MHz
//can perform over XXX operations per second in a HLS design wrapper with interface to the host

/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"497",
	"II":"497"
},
"rtl_resource_usage":{
	"FF":"3103",
	"LUT":"8354",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"42"
}
*/

module mont_mult384_dsp24(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [23:0] N_prime = 24'hfcfffd;
    
    //FSM states
    localparam [2:0] 
        START = 3'b000,
        LOOP_1 = 3'b001,
        N_PRIME_STEP = 3'b010,
        LOOP_2 = 3'b011,
        FINAL_REDUCTION = 3'b100;
        
    reg [23:0] temp [31:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg, breg;
    reg [2:0] current_state;
    reg [4:0] counter_i = 0; //reg used for main loop counting
    reg [3:0] counter_j = 0; //reg used for input loop counting
    reg [23:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [8:0] i_shift_24; assign i_shift_24 = (counter_i << 4) + (counter_i << 3);
    
    reg [383:0] current_row;  //current row to be multiplied
    reg [23:0]  current_word; //current word to be multiplied
    reg [407:0] current_acc;  //current accumulator to be added
    wire [407:0] current_result; 
    
    mult384x24 mult384x24_inst(ap_clk,
                               ap_ce,
                               ap_rst,
                               current_row,
                               current_word,
                               current_acc,
                               current_result); //result + extra carry
    
    wire [47:0] P;
    mult24x24 mult24x24_inst(ap_clk,
                             current_result[23:0],
                             N_prime,
                             P);
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<32; i=i+1)
                temp[i] <= 0;
            counter_i <= 0;
            counter_j <= 0;
            areg <= 0;
            breg <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= LOOP_1;
                    counter_i <= 0;
                    counter_j <= 0;
                    for(i=0; i<32; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 5'd16)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        counter_j <= counter_j + 1'b1;
                        if(counter_j == 4'd0) begin
                            current_row  <= areg;
                            current_word <= breg >> i_shift_24;
                            current_acc <= {temp[counter_i + 16], temp[counter_i + 15],
                                temp[counter_i + 14], temp[counter_i + 13], temp[counter_i + 12],
                                temp[counter_i + 11], temp[counter_i + 10], temp[counter_i + 9],
                                temp[counter_i + 8], temp[counter_i + 7], temp[counter_i + 6], 
                                temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                                temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]};
                        end
                        else if(counter_j == 4'd14) begin //now we need 13 cycles for the output to be produced
                            current_state <= N_PRIME_STEP;
                            counter_j <= 0;
                            //save output
                            {temp[counter_i + 16], temp[counter_i + 15],
                             temp[counter_i + 14], temp[counter_i + 13], temp[counter_i + 12],
                             temp[counter_i + 11], temp[counter_i + 10], temp[counter_i + 9],
                             temp[counter_i + 8], temp[counter_i + 7], temp[counter_i + 6], 
                             temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                             temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]} <= current_result;
                        end
                    end
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //no need to wait as m will be calculated by the time we arrive here
                  m <= P[23:0];
                  current_state <= LOOP_2;
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    counter_j <= counter_j + 1'b1;
                    if(counter_j == 4'd0) begin
                        current_row  <= N;
                        current_word <= m;
                        current_acc <= {temp[counter_i + 16], temp[counter_i + 15],
                                temp[counter_i + 14], temp[counter_i + 13], temp[counter_i + 12],
                                temp[counter_i + 11], temp[counter_i + 10], temp[counter_i + 9],
                                temp[counter_i + 8], temp[counter_i + 7], temp[counter_i + 6], 
                                temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                                temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]};
                    end
                    else if(counter_j == 4'd14) begin //we now we need 21 cycles for the output to be produced
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_i <= counter_i + 1'b1;
                        //save output
                        {temp[counter_i + 16], temp[counter_i + 15],
                         temp[counter_i + 14], temp[counter_i + 13], temp[counter_i + 12],
                         temp[counter_i + 11], temp[counter_i + 10], temp[counter_i + 9],
                         temp[counter_i + 8], temp[counter_i + 7], temp[counter_i + 6], 
                         temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                         temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]} <= current_result;
                    end
                end
              
                FINAL_REDUCTION: begin
                    if(ap_continue)
                        current_state <= START;
                end
            
        endcase
    end
    
    assign result = current_state == FINAL_REDUCTION ? {temp[31], temp[30],
                         temp[29], temp[28], temp[27],
                         temp[26], temp[25], temp[24],
                         temp[23], temp[22], temp[21], 
                         temp[20], temp[19], temp[18],
                         temp[17], temp[16]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule