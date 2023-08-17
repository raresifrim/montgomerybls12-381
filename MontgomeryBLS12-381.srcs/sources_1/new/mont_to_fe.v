/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"205",
	"II":"205"
},
"rtl_resource_usage":{
	"FF":"2224",
	"LUT":"1740",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"25"
}
*/
 
//this is based on the mont_mult384_k64 module modifed in order to accept only one input
//which will be converted from Montgomery form to Field Element
module mont_to_fe_k64(
        input  ap_clk, ap_rst, 
        input  ap_ce, ap_start, ap_continue,
        input  [383:0] a,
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
    reg [63:0] carry_next = 0;
    reg [2:0] current_state;
    reg [2:0] counter_i = 0; //reg used for main loop counting
    reg [2:0] counter_j = 0; //reg used for input loop counting
    reg [2:0] counter_k = 0; //reg used for output loop counting
    reg [63:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [3:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [3:0] i_plus_6; assign i_plus_6 = counter_i + 4'h6;
    wire [8:0] j_shift_64; assign j_shift_64 = counter_j << 6;
    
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
    
    wire [64:0] carry;
    assign carry = temp[i_plus_k] + carry_next;
      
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
                    temp[0] <= a[63:0];
                    temp[1] <= a[127:64];
                    temp[2] <= a[191:128];
                    temp[3] <= a[255:192];
                    temp[4] <= a[319:256];
                    temp[5] <= a[383:320];
                    temp[6] <= 0;
                    temp[7] <= 0;
                    temp[8] <= 0;
                    temp[9] <= 0;
                    temp[10] <= 0;
                    temp[11] <= 0;                 
                end
            
                LOOP_1: begin //loop 1 is replaced by m computation for Montogomery to Field conversion
                    if(counter_i == 3'h6)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        karat_start <= 1'b1; 
                        limb_a <= temp[counter_i];
                        limb_b <= N_prime;
                        current_state <= N_PRIME_STEP;
                    end
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //here we rely on the fact that the delay of the karatsuba multiplier
                  //is big enough so that we can reach this state before m is outputed
                  karat_start <= 1'b0;
                  if(karat_done) begin
                    current_state <= LOOP_2;
                    m <= limb_result[63:0];
                  end  
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    if(counter_k < 3'h6) begin
                        karat_start <= (counter_j < 4'h6); 
                        
                        if(counter_j < 3'h6) begin //push all words one by one into the pipeline
                            limb_a <= m;
                            limb_b <= N >> j_shift_64;
                            counter_j <= counter_j + 1'b1;
                        end
                        
                        //wait for results to be outputed one by one 
                        if(karat_done) begin
                            {carry_next, temp[i_plus_k]} <= limb_result + carry;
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
                        temp[i_plus_6] <= temp[i_plus_6] + carry_next;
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


/* to be placed in RTL Blackbox json file:
"rtl_performance":{
	"latency":"337",
	"II":"337"
},
"rtl_resource_usage":{
	"FF":"1059",
	"LUT":"1299",
	"BRAM":"0",
	"URAM":"0",
	"DSP":"8"
}
*/
 
//this is based on the mont_mult384_k32 module modifed in order to accept only one input
//which will be converted from Montgomery form to Field Element
module mont_to_fe_k32(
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
    reg [31:0] carry_next = 0;
    reg [2:0] current_state;
    reg [3:0] counter_i = 0; //reg used for main loop counting
    reg [3:0] counter_j = 0; //reg used for input loop counting
    reg [3:0] counter_k = 0; //reg used for output loop counting
    reg [31:0] m; //reg that holds N_prime multiplication
    integer i=0;
    
    //comb logic for calculating temp mem address
    wire [4:0] i_plus_k; assign i_plus_k = counter_i + counter_k;
    wire [4:0] i_plus_12; assign i_plus_12 = counter_i + 4'd12;
    wire [8:0] j_shift_32; assign j_shift_32 = counter_j << 5;
    
    //will use only one karatsuba multiplier to process each word serial
    reg karat_start;
    wire karat_done; 
    reg [31:0] limb_a, limb_b;
    wire [63:0] limb_result;
    
    karatsuba32 k32(ap_clk, ap_rst, 
                    karat_start, 
                    limb_a, limb_b, 
                    karat_done,
                    limb_result);
    
    wire [32:0] carry;
    assign carry = temp[i_plus_k] + carry_next;
      
    always@(posedge ap_clk) begin
        if(ap_rst) begin
            current_state <= START;
            for(i=0; i<24; i=i+1)
                temp[i] <= 0;
            carry_next <= 0;
            counter_i <= 0;
            counter_j <= 0;
            counter_k <= 0;
            karat_start <= 0;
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
                    
                    {temp[11], temp[10], temp[9],
                    temp[8], temp[7], temp[6],
                    temp[5], temp[4], temp[3],
                    temp[2], temp[1], temp[0]} <= a;
                    
                    for(i=12; i<24; i=i+1)
                        temp[i] <= 0;
                end
            
                LOOP_1: begin //loop 1 is replaced by m computation for Montogomery to Field conversion
                    if(counter_i == 4'd12)
                        current_state <= FINAL_REDUCTION;
                    else begin 
                        karat_start <= 1'b1; 
                        limb_a <= temp[counter_i];
                        limb_b <= N_prime;
                        current_state <= N_PRIME_STEP;
                    end
                end
            
                
                N_PRIME_STEP: begin //wait for m to be calculated as we can't move further without it
                  //here we rely on the fact that the delay of the karatsuba multiplier
                  //is big enough so that we can reach this state before m is outputed
                  karat_start <= 1'b0;
                  if(karat_done) begin
                    current_state <= LOOP_2;
                    m <= limb_result[31:0];
                  end  
                end
            
                
                LOOP_2: begin //this is the second inner loop of the algorithm
                    if(counter_k < 4'd12) begin
                        karat_start <= (counter_j < 4'd12); 
                        
                        if(counter_j < 4'd12) begin //push all words one by one into the pipeline
                            limb_a <= m;
                            limb_b <= N >> j_shift_32;
                            counter_j <= counter_j + 1'b1;
                        end
                        
                        //wait for results to be outputed one by one 
                        if(karat_done) begin
                            {carry_next, temp[i_plus_k]} <= limb_result + carry;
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
                        temp[i_plus_12] <= temp[i_plus_12] + carry_next;
                    end 
                end
              
                FINAL_REDUCTION: begin
                    if(ap_continue)
                        current_state <= START;
                end
            
        endcase
    end
    
    assign result = current_state == FINAL_REDUCTION ? 
                                    {temp[23], temp[22], temp[21], 
                                    temp[20], temp[19], temp[18],
                                    temp[17], temp[16], temp[15],
                                    temp[14], temp[13], temp[12]} : 384'b0;
    
    assign ap_idle = ~ap_start;
    assign ap_ready = current_state == START;
    assign ap_done = current_state == FINAL_REDUCTION;
    assign result_valid = current_state == FINAL_REDUCTION;

endmodule