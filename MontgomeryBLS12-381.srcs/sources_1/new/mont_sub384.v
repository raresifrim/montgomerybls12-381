`timescale 100ps/100ps
 
module mont_sub384(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab; 
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        FINAL_STEP = 2'b11;
        
    reg [63:0] temp [5:0]; //reg memory that holds the full addition result
    reg [383:0] areg, breg;
    reg carry_next = 0;
    reg [63:0] mask;
    reg [1:0] current_state;
    reg [2:0] counter_j = 0; //reg used for loop counting
    
    integer i=0;
    
    wire [63:0] limb_a, limb_b, limb_n;
    //comb logic for calculating shift amount
    wire [9:0] j_shift_64; assign j_shift_64 = counter_j << 6;
    
    //make the assigment to limb_a based on which input is bigger
    assign limb_a = areg >> j_shift_64;
    assign limb_b = breg >> j_shift_64; 
    assign limb_n = N >> j_shift_64;
    
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<6; i=i+1)
                temp[i] <= 0;
            carry_next <= 0;
            counter_j <= 0;
            areg <= 0;
            breg <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= LOOP_1;
                    carry_next <= 0;
                    counter_j <= 0;
                    for(i=0; i<6; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first loop of the algorithm that performs subtraction
                    if(counter_j < 3'h6) begin //process each word one by one as we need to use the carry from word i at word i+1 
                        {carry_next, temp[counter_j]} <= limb_a - limb_b - carry_next;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin
                        //if MSB word is bigger than MSB word of our modulus we need to substract the modulus
                        //so we jump to second loop where we perform the modulus subtraction
                        //otherwise we can jump directly to the final state that outputs our result
                        if({carry_next,temp[5]} > N[383:320])
                        current_state <= LOOP_2;
                        else
                            current_state <= FINAL_STEP;
                        counter_j <= 3'h0;
                        carry_next <= 0;
                    end
                end
             
                LOOP_2: begin //this is the loop of the algorithm that performs the modulo reduction
                    if(counter_j < 3'h6) begin //push all words one by one into the pipeline
                        {carry_next, temp[counter_j]} <= temp[counter_j] + limb_n + carry_next;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin
                        current_state <= FINAL_STEP;
                        counter_j <= 0;
                        carry_next <= 0;
                    end
                end
              
                FINAL_STEP: begin
                    if(ap_continue)
                        current_state <= START;
                end
            
        endcase
    end
    
    assign result = current_state == FINAL_STEP ? {temp[5], temp[4], temp[3], temp[2], temp[1], temp[0]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_STEP;
    assign result_valid = current_state == FINAL_STEP;

endmodule