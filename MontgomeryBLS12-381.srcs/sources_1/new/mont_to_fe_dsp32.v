/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"289",
	"II":"289"
},
"rtl_resource_usage":{
	"FF":"2632",
	"LUT":"4543",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"59"
}
*/

//this is based on the mont_mult384_dsp32 module modifed in order to accept only one input
//which will be converted from Montgomery form to Field Element
module mont_to_fe_dsp32(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
   //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [31:0] N_prime = 32'hfffcfffd;
    
    //FSM states
    localparam [2:0] 
        START = 3'b000,
        LOOP_1 = 3'b001,
        N_PRIME_STEP = 3'b010,
        LOOP_2 = 3'b011,
        FINAL_REDUCTION = 3'b100;
        
    reg [31:0] temp [23:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg;
    reg [2:0] current_state;
    reg [3:0] counter_i = 0; //reg used for main loop counting
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [31:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [8:0] i_shift_32; assign i_shift_32 = (counter_i << 5);
    
    reg [383:0] current_row;  //current row to be multiplied
    reg [31:0]  current_word; //current word to be multiplied
    reg [415:0] current_acc;  //current accumulator to be added
    wire [415:0] current_result; 
    
    mult384x32 mult384x32_inst(ap_clk,
                               ap_ce,
                               ap_rst,
                               current_row,
                               current_word,
                               current_acc,
                               current_result); //result + extra carry
    
    wire [63:0] P;
    mult32x32 mult32x32_inst(ap_clk,
                             ap_ce,
                             ap_rst,
                             temp[counter_i],
                             N_prime,
                             P);
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<24; i=i+1)
                temp[i] <= 0;
            counter_i <= 0;
            counter_j <= 0;
            areg <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= N_PRIME_STEP;
                    counter_i <= 0;
                    counter_j <= 0;
                    
                    {temp[11], temp[10], temp[9],
                    temp[8], temp[7], temp[6], 
                    temp[5], temp[4], temp[3],
                    temp[2], temp[1], temp[0]} <= a;   
                    
                    for(i=12; i<24; i=i+1)
                        temp[i] <= 0;  
                    areg <= a;
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //here we only wait for 4 cycles
                   if(counter_i == 4'd12)
                        current_state <= FINAL_REDUCTION;
                  else begin 
                    counter_j <= counter_j + 1'b1;
                    if(counter_j == 6'd6) begin
                        m <= P[31:0];
                        counter_j <= 0;
                        current_state <= LOOP_2;
                    end
                  end
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    counter_j <= counter_j + 1'b1;
                    if(counter_j == 5'd0) begin
                        current_row  <= N;
                        current_word <= m;
                        current_acc <= {temp[counter_i + 12],
                                temp[counter_i + 11], temp[counter_i + 10], temp[counter_i + 9],
                                temp[counter_i + 8], temp[counter_i + 7], temp[counter_i + 6], 
                                temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                                temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]};
                    end
                    else if(counter_j == 5'd16) begin //we now we need 15 cycles for the output to be produced
                        current_state <= N_PRIME_STEP;
                        counter_j <= 0;
                        counter_i <= counter_i + 1'b1;
                        //save output
                        {temp[counter_i + 12],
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
    
    assign result = current_state == FINAL_REDUCTION ? {
                         temp[23], temp[22], temp[21], 
                         temp[20], temp[19], temp[18],
                         temp[17], temp[16], temp[15],
                         temp[14], temp[13], temp[12]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule