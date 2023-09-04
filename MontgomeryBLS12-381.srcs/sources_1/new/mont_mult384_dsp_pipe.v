/* to be placed in RTL Blackbox json file:
//RTL resources for 24bit digit size
"rtl_performance":{
	"latency":"831",
	"II":"52"
},
"rtl_resource_usage":{
	"FF":"33661",
	"LUT":"14206",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"48"
}

//RTL resources for 32bit digit size
"rtl_performance":{
	"latency":"575",
	"II":"48"
},
"rtl_resource_usage":{
	"FF":"27262",
	"LUT":"10331",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"60"
}

//RTL resources for 64bit digit size
"rtl_performance":{
	"latency":"485",
	"II":"81"
},
"rtl_resource_usage":{
	"FF":"17341",
	"LUT":"8958",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"114"
}
*/


module mont_mult384_pipe_stage_first #(
        parameter WORD_SIZE = 24
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, b_i,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output [383:0] a_o,
        output [(383 - WORD_SIZE) : 0] b_o
);
    
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    
    if(WORD_SIZE == 24) begin: PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
    end
    else if(WORD_SIZE == 32) begin: PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
    end
    else begin: PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    end
    
    localparam [4:0] NO_OF_REGS = WORD_SIZE == 24 ? 5'd17 : (WORD_SIZE == 32 ? 5'd13 : 5'd7); 
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
    reg [383:0] a_ireg = 0, a_oreg = 0; 
    reg [383:0] b_ireg = 0;
    reg [(383 - WORD_SIZE) : 0] b_oreg = 0;
    reg [(WORD_SIZE + 383) : 0] result_reg = 0;
    reg [1:0] current_state=0;
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [WORD_SIZE - 1 : 0] m=0; //reg that holds N_prime multiplication
    integer i=0;
    reg r_done = 0;
    
    wire [8:0] shift_size;
    reg  m_start=0;
    wire m_done; 
    reg  [WORD_SIZE - 1 : 0] limb_a=0, limb_b=0, limb_c=0;
    wire [WORD_SIZE - 1 : 0] limb_result;
    
    //following two wires behave differently when word size is 64bit and 24/32bit
    //flag for sending inputs that compute m
    wire send_m;
    //flag for asserting the start bit of the multiplier in first loop
    wire start_multiplier;
    generate
        if(WORD_SIZE == 24 || WORD_SIZE == 32) begin
            assign send_m = (counter_j == NO_OF_REGS);
            assign start_multiplier = counter_j < NO_OF_REGS + 1;
        end
        else begin
            assign send_m = counter_k == 5'd1;
            assign start_multiplier = (counter_j < NO_OF_REGS) || (counter_k == 5'd1);
        end
    endgenerate
    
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
            counter_j  <= 0;
            counter_k  <= 0;
            m_start    <= 0;
            a_ireg     <= 0;
            a_oreg     <= 0;
            b_ireg     <= 0;
            b_oreg     <= 0;
            result_reg <= 0;
            limb_a     <= 0;
            limb_b     <= 0;
            limb_c     <= 0;
            r_done     <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start && ap_continue) begin
                    current_state <= LOOP_1;
                    counter_j <= 0;
                    counter_k <= 0;
                    m_start <= 0;
                    limb_a <= 0;
                    limb_b <= 0;
                    limb_c <= 0;
                    for(i=0; i<NO_OF_REGS; i=i+1)
                        temp[i] <= 0;
                    a_ireg <= a_i;
                    b_ireg <= b_i;
                    r_done <= 0;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= start_multiplier; 
          
                    if(counter_j < NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= a_ireg >> shift_size;
                        limb_b <= b_ireg [(WORD_SIZE - 1):0];
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(send_m) begin //after all inputs are sent, we send the inputs for calculating m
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
                    if(counter_k < NO_OF_REGS) begin
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
                            counter_k <= counter_k + 1'b1;
                        end   
                    end
                    else begin
                        current_state <= NEXT_STAGE;
                    end  
                end
              
                NEXT_STAGE: begin
                    for(i=0; i<NO_OF_REGS-1;i=i+1) begin
                        result_reg[i*WORD_SIZE +: WORD_SIZE] <= temp[i+1];
                    end
                    a_oreg <= a_ireg;
                    b_oreg <= b_ireg[383:WORD_SIZE];
                    current_state <= START;
                    r_done <= 1'b1;
                end
            
        endcase
    end
    
    assign result = result_reg;
    assign a_o = a_oreg;
    assign b_o = b_oreg;
    
    assign ap_ready = current_state == START;
    assign ap_done = r_done;
    assign ap_idle = ~ap_start;
    
endmodule


module mont_mult384_pipe_stage_n #(
        parameter WORD_SIZE = 24,
        parameter STAGE_NUMBER = 1 //stage number starts from 1
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, 
        input  [(383 - WORD_SIZE*STAGE_NUMBER) : 0] b_i,
        input  [383:0] result_i,
        output ap_done,
        output [383:0] result_o,
        output [383:0] a_o,
        output [(383 - WORD_SIZE*(STAGE_NUMBER+1)) : 0] b_o
);
    
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    if(WORD_SIZE == 24) begin: PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
    end
    else if(WORD_SIZE == 32) begin: PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
    end
    else begin: PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    end
    
    localparam [4:0] NO_OF_REGS = WORD_SIZE == 24 ? 5'd17 : (WORD_SIZE == 32 ? 5'd13 : 5'd7); 
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE-1:0] temp [NO_OF_REGS-1:0]; //reg memory that holds the full montogmery result
    reg [383:0] a_ireg = 0, a_oreg = 0; 
    reg [(383 - WORD_SIZE*STAGE_NUMBER) : 0] b_ireg = 0;
    reg [(383 - WORD_SIZE*(STAGE_NUMBER+1)) : 0] b_oreg = 0;
    reg [383:0] result_reg = 0;
    reg [1:0] current_state = 0;
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [WORD_SIZE - 1 : 0] m = 0; //reg that holds N_prime multiplication
    integer i=0;
    reg r_done = 0;
    
    wire [8:0] shift_size;
    reg  m_start=0;
    wire m_done; 
    reg  [WORD_SIZE - 1 : 0] limb_a=0, limb_b=0, limb_c=0;
    wire [WORD_SIZE - 1 : 0] limb_result;
    
    //following two wires behave differently when word size is 64bit and 24/32bit
    //flag for sending inputs that compute m
    wire send_m;
    //flag for asserting the start bit of the multiplier in first loop
    wire start_multiplier;
    generate
        if(WORD_SIZE == 24 || WORD_SIZE == 32) begin
            assign send_m = (counter_j == NO_OF_REGS);
            assign start_multiplier = counter_j < NO_OF_REGS + 1;
        end
        else begin
            assign send_m = counter_k == 5'd1;
            assign start_multiplier = (counter_j < NO_OF_REGS) || (counter_k == 5'd1);
        end
    endgenerate
    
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
            counter_j  <= 0;
            counter_k  <= 0;
            m_start    <= 0;
            a_ireg     <= 0;
            a_oreg     <= 0;
            b_ireg     <= 0;
            b_oreg     <= 0;
            result_reg <= 0;
            limb_a     <= 0;
            limb_b     <= 0;
            limb_c     <= 0;
            r_done     <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start && ap_continue) begin
                    current_state <= LOOP_1;
                    counter_j <= 0;
                    counter_k <= 0;
                    m_start <= 0;
                    limb_a <= 0;
                    limb_b <= 0;
                    limb_c <= 0;
                    for(i=0; i<NO_OF_REGS-1; i=i+1)
                        temp[i] <= result_i[i*WORD_SIZE +: WORD_SIZE];
                    temp[NO_OF_REGS-1] <= 0;
                    a_ireg <= a_i;
                    b_ireg <= b_i;
                    r_done <= 0;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= start_multiplier; 
                    
                    if(counter_j < NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= a_ireg >> shift_size;
                        limb_b <= b_ireg [(WORD_SIZE - 1):0];
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(send_m) begin //after all inputs are sent, we send the inputs for calculating m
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
                    if(counter_k < NO_OF_REGS) begin
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
                            counter_k <= counter_k + 1'b1;
                        end   
                    end
                    else begin
                        current_state <= NEXT_STAGE;
                    end
                      
                end
              
                NEXT_STAGE: begin
                    for(i=0; i<NO_OF_REGS-1; i=i+1) begin
                        result_reg[i*WORD_SIZE +: WORD_SIZE] <= temp[i+1];
                    end
                    a_oreg <= a_ireg;
                    b_oreg <= b_ireg[(383 - WORD_SIZE*STAGE_NUMBER) : WORD_SIZE];
                    current_state <= START;
                    r_done <= 1'b1;
                end
            
        endcase
    end
    
    assign result_o = result_reg;
    assign a_o = a_oreg;
    assign b_o = b_oreg;
    
    assign ap_done = r_done;
    
endmodule


module mont_mult384_pipe_stage_last #(
        parameter WORD_SIZE = 24
     
)(      input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a_i, 
        input  [WORD_SIZE-1 : 0] b_i,
        input  [383:0] result_i,
        output ap_done,
        output [383:0] result_o,
        output result_valid
);
    
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    
    if(WORD_SIZE == 24) begin: PARAMS 
        localparam [23:0] N_prime = 24'hfcfffd;
    end
    else if(WORD_SIZE == 32) begin: PARAMS
        localparam [31:0] N_prime = 32'hfffcfffd;
    end
    else begin: PARAMS
        localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    end
    
    localparam [4:0] NO_OF_REGS = WORD_SIZE == 24 ? 5'd17 : (WORD_SIZE == 32 ? 5'd13 : 5'd7); 
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        NEXT_STAGE = 2'b11; //here the module sends the result to the next pipe stage
        
    reg [WORD_SIZE - 1:0] temp [NO_OF_REGS - 1 : 0]; //reg memory that holds the full montogmery result
    reg [383 : 0] a_ireg = 0; 
    reg [WORD_SIZE-1 : 0] b_ireg = 0;
    reg [383:0] result_reg = 0;
    reg [1:0] current_state=0;
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [WORD_SIZE - 1 : 0] m=0; //reg that holds N_prime multiplication
    integer i=0;
    reg r_done = 0;
    
    wire [8:0] shift_size;
    reg  m_start=0;
    wire m_done; 
    reg  [WORD_SIZE - 1 : 0] limb_a=0, limb_b=0, limb_c=0;
    wire [WORD_SIZE - 1 : 0] limb_result;
    
    //following two wires behave differently when word size is 64bit and 24/32bit
    //flag for sending inputs that compute m
    wire send_m;
    //flag for asserting the start bit of the multiplier in first loop
    wire start_multiplier;
    generate
        if(WORD_SIZE == 24 || WORD_SIZE == 32) begin
            assign send_m = (counter_j == NO_OF_REGS);
            assign start_multiplier = counter_j < NO_OF_REGS + 1;
        end
        else begin
            assign send_m = counter_k == 5'd1;
            assign start_multiplier = (counter_j < NO_OF_REGS) || (counter_k == 5'd1);
        end
    endgenerate
    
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
            counter_j  <= 0;
            counter_k  <= 0;
            m_start    <= 0;
            a_ireg     <= 0;
            b_ireg     <= 0;
            result_reg <= 0;
            limb_a     <= 0;
            limb_b     <= 0;
            limb_c     <= 0;
            r_done     <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start && ap_continue) begin
                    current_state <= LOOP_1;
                    counter_j <= 0;
                    counter_k <= 0;
                    m_start <= 0;
                    limb_a <= 0;
                    limb_b <= 0;
                    limb_c <= 0;
                    for(i=0; i<NO_OF_REGS-1; i=i+1)
                        temp[i] <= result_i[i*WORD_SIZE +: WORD_SIZE];
                    temp[NO_OF_REGS-1] <= 0;
                    a_ireg <= a_i;
                    b_ireg <= b_i;
                    r_done <= 0;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    m_start <= start_multiplier; 
                    
                    if(counter_j < NO_OF_REGS - 1) begin //push all words one by one into the pipeline
                        limb_a <= a_ireg >> shift_size;
                        limb_b <= b_ireg;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == NO_OF_REGS - 1) begin //now send 0 as inputs to get last carry for extra temp
                        limb_a <= 0;
                        limb_b <= 0;
                        limb_c <= temp[counter_j];
                        counter_j <= counter_j + 1'b1;
                    end
                    else if(send_m) begin //after all inputs are sent, we send the inputs for calculating m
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
                   if(counter_k < NO_OF_REGS) begin
                        if(m_done) begin
                            temp[counter_k] <= limb_result;
                            counter_k <= counter_k + 1'b1;
                        end   
                    end
                    else begin
                        current_state <= NEXT_STAGE;
                    end
                      
                end
              
                NEXT_STAGE: begin
                    for(i=0; i<NO_OF_REGS-1; i=i+1) begin
                        result_reg[i*WORD_SIZE +: WORD_SIZE] <= temp[i+1];
                    end
                    current_state <= START;
                    r_done <= 1'b1;
                end
            
        endcase
    end
    
    assign result_o = result_reg;
    assign ap_ready = current_state == START;
    assign ap_done = r_done;
    assign result_valid = r_done;
    
endmodule


module mont_mult384_dsp_pipe#(
        parameter WORD_SIZE = 64
     
)(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
);

    localparam integer NO_OF_STAGES = WORD_SIZE == 24 ? 16 : (WORD_SIZE == 32 ? 12 : 6); 
        
    wire [383:0] stage_result [NO_OF_STAGES-2:0];
    wire [383:0] stage_a [NO_OF_STAGES-2:0];
    wire [383:0] stage_b [NO_OF_STAGES-2:0];
    wire [NO_OF_STAGES-2:0] stage_ready;
    wire [NO_OF_STAGES-2:0] stage_done;
            
    mont_mult384_pipe_stage_first #(
        .WORD_SIZE(WORD_SIZE)
    )
    first_stage(
        .ap_clk(ap_clk),
        .ap_rst(ap_rst), 
        .ap_ce(ap_ce),
        .ap_start(ap_start),
        .ap_continue(ap_continue),
        .a_i(a),
        .b_i(b),
        .ap_idle(ap_idle),
        .ap_done(stage_done[0]),
        .ap_ready(ap_ready),
        .result(stage_result[0]),
        .a_o(stage_a[0]),
        .b_o(stage_b[0])
    );
            
    genvar i;    
    for(i=1; i<=NO_OF_STAGES-2; i=i+1) begin
        mont_mult384_pipe_stage_n #(
            .WORD_SIZE(WORD_SIZE),
            .STAGE_NUMBER(i) 
        )
        n_stage(
            .ap_clk(ap_clk),
            .ap_rst(ap_rst), 
            .ap_ce(ap_ce),
            .ap_start(stage_done[i-1]),
            .ap_continue(ap_continue),
            .a_i(stage_a[i-1]), 
            .b_i(stage_b[i-1]),
            .result_i(stage_result[i-1]),
            .ap_done(stage_done[i]),
            .result_o(stage_result[i]),
            .a_o(stage_a[i]),
            .b_o(stage_b[i])
        );
    end
            
    mont_mult384_pipe_stage_last #(
        .WORD_SIZE(WORD_SIZE) 
    )
    last_stage(
        .ap_clk(ap_clk),
        .ap_rst(ap_rst), 
        .ap_ce(ap_ce),
        .ap_start(stage_done[NO_OF_STAGES-2]),
        .ap_continue(ap_continue),
        .a_i(stage_a[NO_OF_STAGES-2]), 
        .b_i(stage_b[NO_OF_STAGES-2]),
        .result_i(stage_result[NO_OF_STAGES-2]),
        .ap_done(ap_done),
        .result_o(result),
        .result_valid(result_valid)
    );

    
endmodule
