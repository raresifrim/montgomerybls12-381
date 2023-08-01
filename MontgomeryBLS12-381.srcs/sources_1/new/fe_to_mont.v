`timescale 100ps/100ps
 
//this is based on the mont_mult384_ws module modifed in order to accept only one input
//which will be converted from Montgomery form to Field Element
(* use_dsp = "yes" *)
module fe_to_mont(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [383:0] R2 = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
    localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    
    //FSM states
    localparam [2:0] 
        START = 4'b0000,
        LOOP_1 = 4'b0001,
        N_PRIME_STEP = 4'b0010,
        LOOP_2 = 4'b0011,
        FINAL_REDUCTION = 4'b0100;
        
    reg [63:0] temp [11:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg;
    reg [63:0] carry_next = 0;
    reg [3:0] current_state;
    reg [3:0] counter_i = 0; //reg used for main loop counting
    reg [3:0] counter_j = 0; //reg used for input loop counting
    reg [3:0] counter_k = 0; //reg used for output loop counting
    reg [63:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [4:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [4:0] i_plus_6; assign i_plus_6 = counter_i + 4'h6;
    wire [9:0] i_shift_64; assign i_shift_64 = counter_i << 6;
    wire [9:0] j_shift_64; assign j_shift_64 = counter_j << 6;
    
    //will use only one karatsuba multiplier to process each word serial
    reg karat_start;
    wire karat_done; 
    reg [63:0] limb_a, limb_b;
    wire [127:0] limb_result;
    
    karatsuba64 k64(ap_clk, ap_rst, 
                    karat_start, 
                    limb_a, limb_b, 
                    karat_done,
                    limb_result);
    //wire [127:0] limb_expected; assign limb_expected = limb_a * limb_b;
    
    wire [128:0] carry;
    //assign carry = temp[i_plus_k] + carry_next;
    
    carry_save_adder#(.WIDTH(128)) csa(
                    limb_result,
                    {{64{1'b0}},temp[i_plus_k]},
                    {{64{1'b0}},carry_next},
                    carry
    );
    
    wire [64:0] last_carry;
    carry_lookahead_adder#(.WIDTH(64)) cla(
                    temp[i_plus_6],
                    carry_next,
                    last_carry
    );
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<12; i=i+1)
                temp[i] <= 0;
            carry_next <= 0;
            counter_i <= 0;
            counter_j <= 0;
            counter_k <= 0;
            karat_start <= 0;
            areg <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= LOOP_1;
                    carry_next <= 0;
                    counter_i <= 0;
                    counter_j <= 0;
                    counter_k <= 0;
                    karat_start <= 0;
                    for(i=0; i<12; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 6)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                    
                        karat_start <= (counter_j < 4'h6) | (counter_k == 4'h1); 
                        //here we run with two parallel counters
                        //first pushes all inputs
                        if(counter_j < 4'h6) begin //push all words one by one into the pipeline
                            limb_a <= areg >> j_shift_64;
                            limb_b <= R2 >> i_shift_64;
                            counter_j <= counter_j + 1'b1;
                        end
                        
                        //second reads back all outputs in advance
                        if(counter_k < 4'h6) begin
                            if(karat_done) begin
                                {carry_next, temp[i_plus_k]} <= carry;
                                counter_k <= counter_k + 1'b1;
                            end 
                            else begin
                                carry_next <= carry_next;
                                counter_k <= counter_k;
                            end
                            
                            //send inputs for computing m in advance
                            //when we have temp[i] prepared
                            if(counter_k == 4'h1) begin
                                limb_a <= temp[counter_i];
                                limb_b <= N_prime;
                            end
                            
                        end 
                        else begin
                            //prepare everything for next loop
                            current_state <= N_PRIME_STEP;
                            counter_j <= 0;
                            counter_k <= 0;
                            carry_next <= 0;
                            temp[i_plus_6] <= last_carry;
                        end
                    end
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //here we rely on the fact that the delay of the karatsuba multiplier
                  //is big enough so that we can reach this state before m is outputed
                  if(karat_done) begin
                    current_state <= LOOP_2;
                    m <= limb_result[63:0];
                  end  
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    if(counter_k < 4'h6) begin
                        karat_start <= (counter_j < 4'h6); 
                        
                        if(counter_j < 4'h6) begin //push all words one by one into the pipeline
                            limb_a <= m;
                            limb_b <= N >> j_shift_64;
                            counter_j <= counter_j + 1'b1;
                        end
                        
                        //wait for results to be outputed one by one 
                        if(karat_done) begin
                            {carry_next, temp[i_plus_k]} <= carry;
                            counter_k <= counter_k + 1'b1;
                        end 
                        else begin
                             carry_next <= carry_next;
                             counter_k <= counter_k;
                        end        
                    end
                    else begin
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_k <= 0;
                        counter_i <= counter_i + 1'b1;
                        carry_next <= 0;
                        temp[i_plus_6] <= last_carry;
                    end 
                end
              
                FINAL_REDUCTION: begin
                    if(ap_continue)
                        current_state <= START;
                end
            
        endcase
    end
    
    assign result = current_state == FINAL_REDUCTION ? {temp[11], temp[10], temp[9], temp[8], temp[7], temp[6]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule