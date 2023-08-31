module mont_mult384_pipe_stage_first #(
        parameter WORD_SIZE = 24
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, b_i,
        output ap_idle, ap_done, ap_ready,
        output [(WORD_SIZE + 383) : 0] result,
        output [383:0] a_o,
        output [(383 - WORD_SIZE) : 0] b_o
);
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    
generate       
    if(WORD_SIZE == 24) begin 
        localparam [23:0] N_prime = 24'hfcfffd;
        integer NO_OF_REGS = 17;  
    end
    else if(WORD_SIZE == 32) begin
        localparam [31:0] N_prime = 32'hfffcfffd;
        integer NO_OF_REGS = 13;
    end
    else begin
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
        integer NO_OF_REGS = 7;
    end
endgenerate    
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
    reg [383:0] areg, breg;
    reg [1:0] current_state;
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [WORD_SIZE - 1 : 0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    wire [8:0] shift_size;
    reg  m_start;
    wire m_done; 
    reg  [WORD_SIZE - 1 : 0] limb_a, limb_b, limb_c;
    wire [WORD_SIZE - 1 : 0] limb_result;
    
generate    
    if(WORD_SIZE == 24) begin 
        assign shift_size = (counter_j << 4) + (counter_j << 3);        
        maddcarry24 maddcarry24_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
        );
    end
    else if(WORD_SIZE == 32) begin
        assign shift_size = counter_j << 5;
        maddcarry32 maddcarry32_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
        );
    end
    else begin
        assign shift_size = counter_j << 6;
        maddcarry64 maddcarry64_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
        );
    end    
endgenerate    
    
    
   
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<NO_OF_REGS; i=i+1)
                temp[i] <= 0;
            counter_j <= 0;
            counter_k <= 0;
            m_start <= 0;
            areg <= 0;
            breg <= 0;
            limb_a <= 0;
            limb_b <= 0;
            limb_c <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= LOOP_1;
                    counter_j <= 0;
                    counter_k <= 0;
                    m_start <= 0;
                    limb_a <= 0;
                    limb_b <= 0;
                    limb_c <= 0;
                    for(i=0; i<NO_OF_REGS; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= (counter_j < (NO_OF_REGS + 1)) || (counter_k == 5'd1); 
                    
                    if(counter_j < NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= areg >> shift_size;
                        limb_b <= breg [(WORD_SIZE - 1):0];
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_k == 5'd1) begin //after all inputs are sent, we send the inputs for calculating m
                        limb_a <= temp[0];
                        limb_b <= N_prime;
                        limb_c <= 0;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= 0;
                    end
                        
                    //second reads back all outputs in advance
                    if(counter_k < NO_OF_REGS) begin
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
                             counter_k <= counter_k + 1'b1;
                        end 
                    end
                    else begin 
                        if(m_done) begin
                            m <= limb_result;
                            current_state <= LOOP_2;
                            counter_j <= 0;
                            counter_k <= 0;
                        end
                    end
                end
               
                LOOP_2: begin //this is the second inner loop of the algorithm
                    m_start <= (counter_j < NO_OF_REGS); 
                        
                    if(counter_j < NO_OF_REGS-1) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> shift_size;
                       limb_c <= temp[counter_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == NO_OF_REGS-1) begin //now send 0 as inputs to get last carry for extra temp
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= temp[counter_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= 0;
                    end
                        
                    //wait for results to be outputed one by one
                    //here counter_k should be incremented only when m_done is high 
                    if(counter_k < NO_OF_REGS)
                        if(m_done) begin
                            temp[i_plus_k] <= limb_result;
                            counter_k <= counter_k + 1'b1;
                        end   
                    else
                        current_state <= NEXT_STAGE;
                      
                end
              
                NEXT_STAGE: begin
                    if(ap_continue)
                        current_state <= START;
                end
            
        endcase
    end
    

    genvar j;
    for(j=0; j<NO_OF_REGS;j=j+1) begin
        assign result[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temps[j] : 0;
    end
    
    assign a_o = current_state == NEXT_STAGE ? areg : 0;
    assign b_o = current_state == NEXT_STAGE ? breg[383 : WORD_SIZE] : 0;
    
    assign ap_idle = !(current_state == START);
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    //assign result_valid = current_state == FINAL_REDUCTION;
    
endmodule
