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
    if(WORD_SIZE == 24) begin : PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
        localparam [4:0] NO_OF_REGS = 17;  
    end
    else if(WORD_SIZE == 32) begin : PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
        localparam [4:0] NO_OF_REGS = 13;
    end
    else begin : PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
        localparam [4:0] NO_OF_REGS = 7;
    end
endgenerate    
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [PARAMS.NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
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
            for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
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
                    for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
                        temp[i] <= 0;
                    areg <= a_i;
                    breg <= b_i;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= (counter_j < (PARAMS.NO_OF_REGS + 1)) || (counter_k == 5'd1); 
                    
                    if(counter_j < PARAMS.NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= areg >> shift_size;
                        limb_b <= breg [(WORD_SIZE - 1):0];
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_k == 5'd1) begin //after all inputs are sent, we send the inputs for calculating m
                        limb_a <= temp[0];
                        limb_b <= PARAMS.N_prime;
                        limb_c <= 0;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= 0;
                    end
                        
                    //second reads back all outputs in advance
                    if(counter_k < PARAMS.NO_OF_REGS) begin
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
                    m_start <= (counter_j < PARAMS.NO_OF_REGS); 
                        
                    if(counter_j < PARAMS.NO_OF_REGS-1) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> shift_size;
                       limb_c <= temp[counter_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS-1) begin //now send 0 as inputs to get last carry for extra temp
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
                    if(counter_k < PARAMS.NO_OF_REGS)
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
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
    for(j=0; j<PARAMS.NO_OF_REGS;j=j+1) begin
        assign result[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
        assign result[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
    end
    
    assign a_o = current_state == NEXT_STAGE ? areg : 0;
    assign b_o = current_state == NEXT_STAGE ? breg[383 : WORD_SIZE] : 0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == NEXT_STAGE;
    
endmodule


module mont_mult384_pipe_stage_n #(
        parameter WORD_SIZE = 24,
        parameter STAGE_NUMBER = 1 //stage number starts from 1
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, 
        input  [(383 - WORD_SIZE*STAGE_NUMBER) : 0] b_i,
        input  [(WORD_SIZE + 383) : 0] result_i,
        output ap_done, ap_ready,
        output [(WORD_SIZE + 383) : 0] result_o,
        output [383:0] a_o,
        output [(383 - WORD_SIZE*(STAGE_NUMBER+1)) : 0] b_o
);
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    
generate       
    if(WORD_SIZE == 24) begin : PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
        localparam [4:0] NO_OF_REGS = 17;  
    end
    else if(WORD_SIZE == 32) begin : PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
        localparam [4:0] NO_OF_REGS = 13;
    end
    else begin : PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
        localparam [4:0] NO_OF_REGS = 7;
    end
endgenerate    
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [PARAMS.NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
    reg [383:0] areg; 
    reg [(383 - WORD_SIZE*STAGE_NUMBER) : 0] breg;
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
            for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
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
                    for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
                        temp[i] <= result_i[i*WORD_SIZE +: (WORD_SIZE-1)];
                    areg <= a_i;
                    breg <= b_i;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= (counter_j < (PARAMS.NO_OF_REGS + 1)) || (counter_k == 5'd1); 
                    
                    if(counter_j < PARAMS.NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= areg >> shift_size;
                        limb_b <= breg [(WORD_SIZE - 1):0];
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_k == 5'd1) begin //after all inputs are sent, we send the inputs for calculating m
                        limb_a <= temp[0];
                        limb_b <= PARAMS.N_prime;
                        limb_c <= 0;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= 0;
                    end
                        
                    //second reads back all outputs in advance
                    if(counter_k < PARAMS.NO_OF_REGS) begin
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
                    m_start <= (counter_j < PARAMS.NO_OF_REGS); 
                        
                    if(counter_j < PARAMS.NO_OF_REGS-1) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> shift_size;
                       limb_c <= temp[counter_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS-1) begin //now send 0 as inputs to get last carry for extra temp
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
                    if(counter_k < PARAMS.NO_OF_REGS)
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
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
    for(j=0; j<PARAMS.NO_OF_REGS;j=j+1) begin
        assign result_o[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
        assign result_o[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
    end
    
    assign a_o = current_state == NEXT_STAGE ? areg : 0;
    assign b_o = current_state == NEXT_STAGE ? breg[(383 - WORD_SIZE*STAGE_NUMBER) : WORD_SIZE] : 0;
    
    assign ap_ready = current_state == START;
    assign ap_done = current_state == NEXT_STAGE;
    
endmodule


module mont_mult384_pipe_stage_last #(
        parameter WORD_SIZE = 24
     
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, 
        input  [WORD_SIZE-1 : 0] b_i,
        input  [(WORD_SIZE + 383) : 0] result_i,
        output ap_done, ap_ready,
        output [383 : 0] result_o,
        output result_valid
);
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    
generate       
    if(WORD_SIZE == 24) begin : PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
        localparam [4:0] NO_OF_REGS = 17;  
    end
    else if(WORD_SIZE == 32) begin : PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
        localparam [4:0] NO_OF_REGS = 13;
    end
    else begin : PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
        localparam [4:0] NO_OF_REGS = 7;
    end
endgenerate    
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [PARAMS.NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
    reg [383:0] areg; 
    reg [WORD_SIZE-1 : 0] breg;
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
            for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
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
                    for(i=0; i<PARAMS.NO_OF_REGS; i=i+1)
                        temp[i] <= result_i[i*WORD_SIZE +: (WORD_SIZE-1)];
                    areg <= a_i;
                    breg <= b_i;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= (counter_j < (PARAMS.NO_OF_REGS + 1)) || (counter_k == 5'd1); 
                    
                    if(counter_j < PARAMS.NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= areg >> shift_size;
                        limb_b <= breg;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_k == 5'd1) begin //after all inputs are sent, we send the inputs for calculating m
                        limb_a <= temp[0];
                        limb_b <= PARAMS.N_prime;
                        limb_c <= 0;
                        counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= 0;
                    end
                        
                    //second reads back all outputs in advance
                    if(counter_k < PARAMS.NO_OF_REGS) begin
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
                    m_start <= (counter_j < PARAMS.NO_OF_REGS); 
                        
                    if(counter_j < PARAMS.NO_OF_REGS-1) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> shift_size;
                       limb_c <= temp[counter_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == PARAMS.NO_OF_REGS-1) begin //now send 0 as inputs to get last carry for extra temp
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
                    if(counter_k < PARAMS.NO_OF_REGS)
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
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
    for(j=0; j<PARAMS.NO_OF_REGS-1;j=j+1) begin
        assign result_o[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
        assign result_o[j*WORD_SIZE + (WORD_SIZE - 1): j * WORD_SIZE] = current_state == NEXT_STAGE ? temp[j] : 0;
    end
    
    assign ap_ready = current_state == START;
    assign ap_done = current_state == NEXT_STAGE;
    assign result_valid = current_state == NEXT_STAGE;
    
endmodule


module mont_mult384_dsp_pipe#(
        parameter WORD_SIZE = 24
     
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
);
   
    generate
        if(WORD_SIZE==24) begin: PARAMS
            localparam NO_OF_STAGES = 16;
        end
        else if(WORD_SIZE==32) begin: PARAMS
            localparam NO_OF_STAGES = 12;
        end
        else begin: PARAMS
            localparam NO_OF_STAGES = 6;
        end
    endgenerate
    
    wire [(WORD_SIZE + 383) : 0]       stage_result [PARAMS.NO_OF_STAGES - 1 : 0];
    wire [383 : 0]                     stage_a [PARAMS.NO_OF_STAGES - 1 : 0];
    wire [383 : 0]                     stage_b [PARAMS.NO_OF_STAGES - 1 : 0];
    wire [PARAMS.NO_OF_STAGES - 1 : 0] stage_continue;
    wire [PARAMS.NO_OF_STAGES - 1 : 0] stage_ready;
    wire [PARAMS.NO_OF_STAGES - 1 : 0] stage_done;

    assign ap_ready = stage_ready[0];
    assign stage_continue[5] = ap_continue;
    
    mont_mult384_pipe_stage_first #(
        .WORD_SIZE(WORD_SIZE)
    )
    first_stage(
        ap_clk, ap_rst, 
        ap_ce, ap_start, 
        stage_continue[0],
        a, b,
        ap_idle, stage_done[0], stage_ready[0],
        stage_result[0],
        stage_a[0],
        stage_b[0]
    );
    
    genvar i;
    for(i=1; i<=PARAMS.NO_OF_STAGES; i=i+1) begin
        
        mont_mult384_pipe_stage_n #(
            .WORD_SIZE(WORD_SIZE),
            .STAGE_NUMBER(i) 
        )
        n_stage(
            ap_clk, ap_rst, 
            ap_ce, ap_start, ap_continue,
            stage_a[i-1], 
            stage_b[i-1],
            stage_result[i-1],
            ap_done, ap_ready,
            stage_result[i],
            stage_a[i],
            stage_b[i]
        );
    
    end
    
    mont_mult384_pipe_stage_last #(
        .WORD_SIZE(WORD_SIZE) 
    )
    last_stage(
        ap_clk, ap_rst, 
        ap_ce, ap_start, ap_continue,
        stage_a[NO_OF_STAGES-1], 
        stage_b[NO_OF_STAGES-1],
        stage_result[NO_OF_STAGES-1],
        ap_done, ap_ready,
        result,
        result_valid
);
    
endmodule
