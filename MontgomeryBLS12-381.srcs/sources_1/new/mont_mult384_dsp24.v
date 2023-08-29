//processes the 384bit inputs as 24bit words in a digit-parallel manner
//using a parallel DSP Multiplier for the partial products, the FSM is sending a row of 24bit words
//afterwards the partial products are processed by a series of cascaded DSPs that act as adders
//the processing is done by the mult384x24 module which performs the Multiply and Add operations on DSPs only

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

module mont_mult384_dsp24_rp(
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


/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"801",
	"II":"801"
},
"rtl_resource_usage":{
	"FF":"1724",
	"LUT":"1544",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"3"
}
*/

module mont_mult384_dsp24_rs(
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
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        FINAL_REDUCTION = 2'b11;
        
    reg [23:0] temp [31:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg, breg;
    reg [1:0] current_state;
    reg [4:0] counter_i = 0; //reg used for main loop counting
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [23:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [4:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [4:0] i_plus_j; assign i_plus_j = counter_i + counter_j;
    wire [8:0] i_shift_24; assign i_shift_24 = (counter_i << 4) + (counter_i << 3);
    wire [8:0] j_shift_24; assign j_shift_24 = (counter_j << 4) + (counter_j << 3);
    
    //will use only one karatsuba multiplier to process each word serial
    reg m_start;
    wire m_done; 
    reg [23:0] limb_a, limb_b, limb_c;
    wire [23:0] limb_result;
    
    maddcarry24 maddcarry24_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
    );
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<32; i=i+1)
                temp[i] <= 0;
            counter_i <= 0;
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
                    counter_i <= 0;
                    counter_j <= 0;
                    counter_k <= 0;
                    m_start <= 0;
                    limb_a <= 0;
                    limb_b <= 0;
                    limb_c <= 0;
                    for(i=0; i<32; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 5'd16)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        m_start <= (counter_j < 5'd18); 
                        //here we run with two parallel counters
                        //first pushes all inputs
                        if(counter_j < 5'd16) begin //push all words one by one into the pipeline
                            limb_a <= areg >> j_shift_24;
                            limb_b <= breg >> i_shift_24;
                            limb_c <= temp[i_plus_j];
                            counter_j <= counter_j + 1'b1;
                        end
                        else if(counter_j == 5'd16) begin //now send 0 as inputs to get last carry for extra temp
                            limb_a <= 0;
                            limb_b <= 0;
                            limb_c <= temp[i_plus_j];
                            counter_j <= counter_j + 1'b1;
                        end
                        else if(counter_j == 5'd17) begin //after all inputs are sent, we send the inputs for calculating m
                            limb_a <= temp[counter_i];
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
                        if(counter_k < 5'd17) begin
                            if(m_done) begin
                                temp[i_plus_k] <= limb_result;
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
                end
               
                LOOP_2: begin //this is the second inner loop of the algorithm
                    m_start <= (counter_j < 5'd17); 
                        
                    if(counter_j < 5'd16) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> j_shift_24;
                       limb_c <= temp[i_plus_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else if(counter_j == 5'd16) begin //now send 0 as inputs to get last carry for extra temp
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= temp[i_plus_j];
                       counter_j <= counter_j + 1'b1;
                    end
                    else begin //send 0 to clear all registers for next loop
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= 0;
                    end
                        
                    //wait for results to be outputed one by one
                    //here counter_k should be incremented only when m_done is high 
                    if(counter_k < 5'd17) begin
                        if(m_done) begin
                            temp[i_plus_k] <= limb_result;
                            counter_k <= counter_k + 1'b1;
                        end
                    end    
                    else begin
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_k <= 0;
                        counter_i <= counter_i + 1'b1;            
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


/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"917",
	"II":"917"
},
"rtl_resource_usage":{
	"FF":"1378",
	"LUT":"1055",
	"BRAM":"1",
	"URAM":"0",
	"DSP":"3"
}
*/

module mont_mult384_dsp24_bram(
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
        START       = 3'b000,
        LOOP_1      = 3'b001,
        LOOP_2      = 3'b010,
        READ_RESULT = 3'b011,
        DONE        = 3'b100;
        
   //reg [23:0] temp [31:0]; //reg memory that holds the full montogmery result
    
   //  Xilinx Simple Dual Port Single Clock RAM
   parameter RAM_WIDTH = 64; //this is a combination for a single block
   parameter RAM_DEPTH = 512; 
  
   reg [clogb2(RAM_DEPTH-1)-1:0] addra = 0; // Write address bus, width determined from RAM_DEPTH
   reg [clogb2(RAM_DEPTH-1)-1:0] addrb = 0; // Read address bus, width determined from RAM_DEPTH
   reg [RAM_WIDTH-1:0] dina = 0;          // RAM input data
   reg wea = 0;                           // Write enable
   reg enb = 0;                           // Read Enable, for additional power savings, disable when not in use
   wire [RAM_WIDTH-1:0] doutb; 
   
    xilinx_simple_dual_port_1_clock_ram temp_regs(
     .addra(addra),   // Write address bus, width determined from RAM_DEPTH
     .addrb(addrb),   // Read address bus, width determined from RAM_DEPTH
     .dina(dina),     // RAM input data, width determined from RAM_WIDTH
     .clka(ap_clk),   // Clock
     .wea(wea),       // Write enable
     .enb(enb),	     // Read Enable, for additional power savings, disable when not in use
     .rstb(1'b0),     // Output reset (does not affect memory contents)
     .regceb(1'b1),   // Output register enable
     .doutb(doutb)    // RAM output data, width determined from RAM_WIDTH
    );
    
    reg [383:0] result_reg = 0;
    reg [383:0] areg = 0, breg = 0;
    reg [2:0] current_state = 0;
    reg [4:0] counter_i = 0; //reg used for main loop counting
    reg [4:0] counter_j = 0; //reg used for input loop counting
    wire [4:0] counter_j_delayed; //reg used for input loop counting
    reg [4:0] counter_k = 0; //reg used for output loop counting
    reg [23:0] m = 0; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [4:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [4:0] i_plus_j; assign i_plus_j = counter_i + counter_j;
    wire [8:0] i_shift_24; assign i_shift_24 = (counter_i << 4) + (counter_i << 3);
    wire [8:0] j_shift_24; assign j_shift_24 = (counter_j_delayed << 4) + (counter_j_delayed << 3);
    
    //will use only one karatsuba multiplier to process each word serial
    reg m_start = 0;
    wire m_start_delayed;
    wire m_done; 
    reg [23:0] limb_a = 0, limb_b = 0, limb_c = 0;
    wire [23:0] limb_result;
    
    maddcarry24 maddcarry24_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start_delayed, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
    );
    
    
    delay_line#(.WIDTH(1),.LENGTH(3)) delay_mstart(
                   ap_clk, ap_ce,
                   m_start,
                   m_start_delayed);
                   
    delay_line#(.WIDTH(5),.LENGTH(3)) delay_counterj(
                   ap_clk, ap_ce,
                   counter_j,
                   counter_j_delayed);               

    
    //logic for the control and data path
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            m_start <= 0;
            limb_a  <= 0;
            limb_b  <= 0;
            limb_c  <= 0;
            wea     <= 0;
            enb     <= 0;
            addra   <= 0; 
            dina    <= 0;
            addrb   <= 0;
        end
        else if(ap_ce)
        case(current_state)
        START: begin
             m_start <= 0;
             limb_a  <= 0;
             limb_b  <= 0;
             limb_c  <= 0;
             wea     <= 0;
             enb     <= 0;
             addra   <= 0; 
             dina    <= 0;
             addrb   <= 0;
        end
        
        LOOP_1: begin
            addrb   <= (counter_j == 5'd17) ? {4'b0, counter_i} : {4'b0, i_plus_j}; 
            m_start <= (counter_j < 5'd18);
            enb     <= (counter_j < 5'd18); 
            
            if(counter_j_delayed < 5'd16 && counter_j > 5'd1) begin //push all words one by one into the pipeline
                limb_a <= areg >> j_shift_24;
                limb_b <= breg >> i_shift_24;
                limb_c <= doutb[23:0]; //temp[i_plus_j];
            end
            else if(counter_j_delayed == 5'd16) begin //now send 0 as inputs to get last carry for extra temp
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= doutb[23:0];
            end
            else if(counter_j_delayed == 5'd17) begin //after all inputs are sent, we send the inputs for calculating m
                limb_a <= doutb[23:0]; //temp[counter_i];
                limb_b <= N_prime;
                limb_c <= 0;
            end
            else begin //send 0 to clear all registers for next loop
                 limb_a <= 0;
                 limb_b <= 0;
                 limb_c <= 0;
            end
            
            
            if(counter_k < 5'd17 && m_done) begin
                 addra <= {4'b0, i_plus_k}; 
                 dina  <= {40'b0, limb_result};
                 wea   <= 1'b1;
            end 
            else begin
                wea   <= 0;
                addra <= 0; 
                dina  <= 0;
            end
        end
        
        LOOP_2: begin
            m_start <= (counter_j < 5'd17);
            enb     <= (counter_j < 5'd17);
            addrb   <= {4'b0, i_plus_j};  
            
            if(counter_j_delayed < 5'd16 && counter_j > 5'd1) begin //push all words one by one into the pipeline
                limb_a <= m;
                limb_b <= N >> j_shift_24;
                limb_c <= doutb[23:0]; //temp[i_plus_j];
            end
            else if(counter_j_delayed == 5'd16) begin //now send 0 as inputs to get last carry for extra temp
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= doutb[23:0]; //temp[i_plus_j];
            end
            else begin //send 0 to clear all registers for next loop
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= 0;
            end
            
           
            if(counter_k < 5'd17 && m_done) begin
                addra <= {4'b0, i_plus_k}; 
                dina  <= {40'b0, limb_result};
                wea   <= 1'b1;
            end
            else begin
                 wea   <= 0;
                 addra <= 0; 
                 dina  <= 0;
            end                
        end
        
        READ_RESULT: begin
             limb_a  <= 0;
             limb_b  <= 0;
             limb_c  <= 0;
             wea     <= (counter_j < 5'd17);
             addra   <= {4'b0, counter_j + 5'd16}; 
             dina    <= 0;
             m_start <= 0;
             enb     <= (counter_j < 5'd17);
             addrb   <= {4'b0, counter_j + 5'd16}; 
        end
        
        default: begin
            wea     <= 0;
            addra   <= 0; 
            dina    <= 0;
            enb     <= 0;
            addrb   <= 0;
            limb_a  <= 0;
            limb_b  <= 0;
            limb_c  <= 0;
            m_start <= 0; 
        end
        endcase
    end 
   
    //logic of the FSM and counters  
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            counter_i     <= 0;
            counter_j     <= 0;
            counter_k     <= 0;
            areg          <= 0;
            breg          <= 0;
            m             <= 0;
        end
        else if(ap_ce)
            case(current_state) //start algorithm on active ap_start and reset everything
                START: if(ap_start) begin
                    current_state <= LOOP_1;
                    counter_i     <= 0;
                    counter_j     <= 0;
                    counter_k     <= 0;
                    areg          <= a;
                    breg          <= b;
                    m             <= 0;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 5'd16) begin
                        current_state <= READ_RESULT;
                    end
                    else begin 
                        counter_j <= (counter_j < 5'd18) ? counter_j + 1'b1 : counter_j;
                        
                        if(counter_k < 5'd17)
                           counter_k <= m_done ? counter_k + 1'b1 : counter_k;
                        else begin 
                           m <= limb_result;
                           current_state <= LOOP_2;
                           counter_j <= 0;
                           counter_k <= 0;
                        end
                    end
                end
               
                LOOP_2: begin //this is the second inner loop of the algorithm
                    
                    counter_j <= (counter_j < 5'd17) ? counter_j + 1'b1 : counter_j;
                        
                    if(counter_k < 5'd17)
                        counter_k <= m_done ? counter_k + 1'b1 : counter_k;
                    else begin
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_k <= 0;
                        counter_i <= counter_i + 1'b1;
                    end
                end
                
                READ_RESULT: begin
                    counter_j <= (counter_j < 5'd16) ? counter_j + 1'b1 : counter_j;
                    if(counter_j_delayed < 5'd16 || counter_j < 5'd16)
                        result_reg <= {doutb[23:0], result_reg[383:24]};
                    else
                        current_state <= DONE;
                end
                
                DONE:
                    if(ap_continue && ap_start)
                        current_state <= START;
        endcase
    end
    
    assign result = current_state == DONE ? result_reg : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == DONE;
    assign result_valid = current_state == DONE;
    
    function integer clogb2;
    input integer depth;
      for (clogb2=0; depth>0; clogb2=clogb2+1)
        depth = depth >> 1;
    endfunction
    
endmodule