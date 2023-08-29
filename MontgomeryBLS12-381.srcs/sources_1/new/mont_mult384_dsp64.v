//processes the 384bit inputs as 64bit words in a digit-parallel manner
//using a parallel DSP Multiplier for the partial products, the FSM is sending a row of 64bit words
//afterwards the partial products are processed by a series of cascaded DSPs that act as adders
//the processing is done by the mult384x64 module which performs the Multiply and Add operations on DSPs only
//total latency is of 415 cycles and maximum frequency achieved with HLS wrapper(for AXI interfaces) is XXX MHz
//can perform over XXX operations per second in a HLS design wrapper with AXIM interface to the host
/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"415",
	"II":"415"
},
"rtl_resource_usage":{
	"FF":"6045",
	"LUT":"6793",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"120"
}
*/
module mont_mult384_dsp64_rp(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    
    //FSM states
    localparam [2:0] 
        START = 3'b000,
        LOOP_1 = 3'b001,
        N_PRIME_STEP = 3'b010,
        LOOP_2 = 3'b011,
        FINAL_REDUCTION = 3'b100;
        
    reg [63:0] temp [11:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg, breg;
    reg [2:0] current_state;
    reg [2:0] counter_i = 0; //reg used for main loop counting
    reg [4:0] counter_j = 0; //reg used for input loop counting
    reg [63:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [8:0] i_shift_64; assign i_shift_64 = (counter_i << 6);
    
    reg [383:0] current_row;  //current row to be multiplied
    reg [63:0]  current_word; //current word to be multiplied
    reg [447:0] current_acc;  //current accumulator to be added
    wire [447:0] current_result; 
    
    mult384x64 mult384x32_inst(ap_clk,
                               ap_ce,
                               ap_rst,
                               current_row,
                               current_word,
                               current_acc,
                               current_result); //result + extra carry
    
    wire [127:0] P;
    mult64x64 mult64x64_inst(ap_clk,
                             ap_ce,
                             ap_rst,
                             current_result[63:0], //this will always be temp[counter[i]] which is the first calculated
                             N_prime,
                             P);
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<12; i=i+1)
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
                    for(i=0; i<12; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 3'd6)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        counter_j <= counter_j + 1'b1;
                        if(counter_j == 5'd0) begin
                            current_row  <= areg;
                            current_word <= breg >> i_shift_64;
                            current_acc <= {temp[counter_i + 6], 
                                temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                                temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]};
                        end
                        else if(counter_j == 5'd29) begin //now we need 29 cycles for the output to be produced
                            current_state <= N_PRIME_STEP;
                            counter_j <= 0;
                            //save output
                            {temp[counter_i + 6], 
                             temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                             temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]} <= current_result;
                        end
                    end
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //we need 10 extra cycles for the mult64x64 module to produce m
                  counter_j <= counter_j + 1'b1;
                  if(counter_j == 5'd8) begin
                    m <= P[63:0];
                    current_state <= LOOP_2;
                    counter_j <= 0;
                  end
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    counter_j <= counter_j + 1'b1;
                    if(counter_j == 5'd0) begin
                        current_row  <= N;
                        current_word <= m;
                        current_acc <= {temp[counter_i + 6], 
                                temp[counter_i + 5], temp[counter_i + 4], temp[counter_i + 3],
                                temp[counter_i + 2], temp[counter_i + 1], temp[counter_i]};
                    end
                    else if(counter_j == 5'd29) begin //we now we need 15 cycles for the output to be produced
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_i <= counter_i + 1'b1;
                        //save output
                        {temp[counter_i + 6], 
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
                         temp[11], temp[10], temp[9], 
                         temp[8], temp[7], temp[6]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule


/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"475",
	"II":"475"
},
"rtl_resource_usage":{
	"FF":"2496",
	"LUT":"1943",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"19"
}
*/
module mont_mult384_dsp64_rs(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    
    //FSM states
    localparam [1:0] 
        START = 2'b00,
        LOOP_1 = 2'b01,
        LOOP_2 = 2'b10,
        FINAL_REDUCTION = 2'b11;
        
    reg [63:0] temp [11:0]; //reg memory that holds the full montogmery result
    reg [383:0] areg = 0, breg = 0;
    reg [1:0] current_state = 0;
    reg [2:0] counter_i = 0; //reg used for main loop counting
    reg [2:0] counter_j = 0; //reg used for input loop counting
    reg [2:0] counter_k = 0; //reg used for output loop counting
    reg [63:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [3:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [3:0] i_plus_j; assign i_plus_j = counter_i + counter_j;
    wire [8:0] i_shift_64; assign i_shift_64 = counter_i << 6;
    wire [8:0] j_shift_64; assign j_shift_64 = counter_j << 6;
    
    //will use only one karatsuba multiplier to process each word serial
    reg m_start = 0;
    wire m_done; 
    reg [63:0] limb_a = 0, limb_b = 0, limb_c = 0;
    wire [63:0] limb_result;
    
    maddcarry64 maddcarry64_inst(
            ap_clk, ap_ce, ap_rst, 
            m_start, 
            limb_a, limb_b, limb_c, 
            limb_result, 
            m_done
    );
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<12; i=i+1)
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
                    for(i=0; i<12; i=i+1)
                        temp[i] <= 0;
                    areg <= a;
                    breg <= b;
                end
            
                LOOP_1: begin //this is the first inner loop of the algorithm
                    if(counter_i == 3'd6)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        counter_j <= counter_j == 3'd7 ? counter_j : counter_j + 1'b1;
                        m_start <= (counter_j < 3'd7) || counter_k == 3'd1; 
                        //here we run with two parallel counters
                        //first pushes all inputs
                        if(counter_j < 4'd6) begin //push all words one by one into the pipeline
                            limb_a <= areg >> j_shift_64;
                            limb_b <= breg >> i_shift_64;
                            limb_c <= temp[i_plus_j];
                        end
                        else if(counter_j == 4'd6) begin //now send 0 as inputs to get last carry for extra temp
                            limb_a <= 0;
                            limb_b <= 0;
                            limb_c <= temp[i_plus_j];
                        end
                        else if(counter_k == 3'd1) begin //after all inputs are sent, and we get the first result we send the inputs for calculating m
                            limb_a <= temp[counter_i];
                            limb_b <= N_prime;
                            limb_c <= 0;
                        end
                        else begin //send 0 to clear all registers for next loop
                            limb_a <= 0;
                            limb_b <= 0;
                            limb_c <= 0;
                       end
                        
                        //second reads back all outputs in advance
                        if(counter_k < 3'd7) begin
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
                    counter_j <= counter_j == 3'd7 ? counter_j : counter_j + 1'b1;
                    m_start <= (counter_j < 3'd7); 
                        
                    if(counter_j < 3'd6) begin //push all words one by one into the pipeline
                       limb_a <= m;
                       limb_b <= N >> j_shift_64;
                       limb_c <= temp[i_plus_j];
                    end
                    else if(counter_j == 3'd6) begin //now send 0 as inputs to get last carry for extra temp
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= temp[i_plus_j];
                    end
                    else begin //send 0 to clear all registers for next loop
                       limb_a <= 0;
                       limb_b <= 0;
                       limb_c <= 0;
                    end
                        
                    //wait for results to be outputed one by one
                    //here counter_k should be incremented only when m_done is high 
                    if(counter_k < 3'd7) begin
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
    
    assign result = current_state == FINAL_REDUCTION ? {
                         temp[11], temp[10], temp[9], 
                         temp[8], temp[7], temp[6]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule



/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"539",
	"II":"539"
},
"rtl_resource_usage":{
	"FF":"2192",
	"LUT":"1599",
	"BRAM":"1",
	"URAM":"0",
	"DSP":"19"
}
*/
module mont_mult384_dsp64_bram(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a, b,
        output ap_idle, ap_done, ap_ready,
        output [383:0] result,
        output result_valid
    );
    
    //Modulus prime defined as constant for now
    localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
    localparam [63:0] N_prime = 64'h89f3fffcfffcfffd;
    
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
    reg [63:0] m = 0; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [4:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [4:0] i_plus_j; assign i_plus_j = counter_i + counter_j;
    wire [8:0] i_shift_64; assign i_shift_64 = counter_i << 6;
    wire [8:0] j_shift_64; assign j_shift_64 = counter_j_delayed << 6;
    
    //will use only one karatsuba multiplier to process each word serial
    reg m_start = 0;
    wire m_start_delayed;
    wire m_done; 
    reg [63:0] limb_a = 0, limb_b = 0, limb_c = 0;
    wire [63:0] limb_result;
    
    maddcarry64 maddcarry64_inst(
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
            addrb   <= (counter_j == 5'd7) ? {4'b0, counter_i} : {4'b0, i_plus_j}; 
            m_start <= (counter_j < 5'd7) || (counter_k == 5'd1);
            enb     <= (counter_j < 5'd7) || (counter_k == 5'd1); 
            
            if(counter_j_delayed < 5'd6 && counter_j > 5'd1) begin //push all words one by one into the pipeline
                limb_a <= areg >> j_shift_64;
                limb_b <= breg >> i_shift_64;
                limb_c <= doutb; //temp[i_plus_j];
            end
            else if(counter_j_delayed == 5'd6) begin //now send 0 as inputs to get last carry for extra temp
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= doutb;
            end
            else if(counter_k == 5'd4) begin //after all inputs are sent, we send the inputs for calculating m
                limb_a <= doutb; //temp[counter_i];
                limb_b <= N_prime;
                limb_c <= 0;
            end
            else begin //send 0 to clear all registers for next loop
                 limb_a <= 0;
                 limb_b <= 0;
                 limb_c <= 0;
            end
            
            
            if(counter_k < 5'd7 && m_done) begin
                 addra <= {4'b0, i_plus_k}; 
                 dina  <= limb_result;
                 wea   <= 1'b1;
            end 
            else begin
                wea   <= 0;
                addra <= 0; 
                dina  <= 0;
            end
        end
        
        LOOP_2: begin
            m_start <= (counter_j < 5'd7);
            enb     <= (counter_j < 5'd7);
            addrb   <= {4'b0, i_plus_j};  
            
            if(counter_j_delayed < 5'd6 && counter_j > 5'd1) begin //push all words one by one into the pipeline
                limb_a <= m;
                limb_b <= N >> j_shift_64;
                limb_c <= doutb; //temp[i_plus_j];
            end
            else if(counter_j_delayed == 5'd6) begin //now send 0 as inputs to get last carry for extra temp
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= doutb; //temp[i_plus_j];
            end
            else begin //send 0 to clear all registers for next loop
                limb_a <= 0;
                limb_b <= 0;
                limb_c <= 0;
            end
            
           
            if(counter_k < 5'd7 && m_done) begin
                addra <= {4'b0, i_plus_k}; 
                dina  <= limb_result;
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
             wea     <= (counter_j < 5'd7);
             addra   <= {4'b0, counter_j + 5'd6}; 
             dina    <= 0;
             m_start <= 0;
             enb     <= (counter_j < 5'd17);
             addrb   <= {4'b0, counter_j + 5'd6}; 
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
                    if(counter_i == 5'd6) begin
                        current_state <= READ_RESULT;
                    end
                    else begin 
                        counter_j <= (counter_j < 5'd7) ? counter_j + 1'b1 : counter_j;
                        
                        if(counter_k < 5'd7)
                           counter_k <= m_done ? counter_k + 1'b1 : counter_k;
                        else if(m_done) begin
                            m <= limb_result;
                            current_state <= LOOP_2;
                            counter_j <= 0;
                            counter_k <= 0;
                        end
                    end
                end
               
                LOOP_2: begin //this is the second inner loop of the algorithm
                    
                    counter_j <= (counter_j < 5'd7) ? counter_j + 1'b1 : counter_j;
                        
                    if(counter_k < 5'd7)
                        counter_k <= m_done ? counter_k + 1'b1 : counter_k;
                    else begin
                        current_state <= LOOP_1;
                        counter_j <= 0;
                        counter_k <= 0;
                        counter_i <= counter_i + 1'b1;
                    end
                end
                
                READ_RESULT: begin
                    counter_j <= (counter_j < 5'd6) ? counter_j + 1'b1 : counter_j;
                    if(counter_j_delayed < 5'd6 || counter_j < 5'd6)
                        result_reg <= {doutb, result_reg[383:64]};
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