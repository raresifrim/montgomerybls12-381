//Parameterizable Pipelined adder
//Performs the operation out_o = a_i + b_i
//cin_i and cout_o are one-bit carry in and carry out signals respectively
//Each stage executes a 16 bit addition
module adder # (
    parameter width = 64
)
(
    input clk_i,
    input ap_start,
    input cin_i,
    input [width-1:0] a_i, b_i,
    output [width:0] out_o,
    output ap_done
);

localparam num_adders = width/16; // Number of 16-bit adders to be instantiated
//handle 2 adders case separately
//for a single 16bit adder instantiate adder_16bit directly
generate  
    if(width/16 > 2) begin
        
        wire [num_adders : 0] carry_int ; // Internal carry chain
        assign carry_int[0] = cin_i;
        assign out_o[width] = carry_int[num_adders];

        reg [num_adders - 1 : 0] shift_register = 0;
        initial #0 shift_register = 0; //initialize register with 0; 

        //propagate the ap_start to ap_done to flag the computation of one input
        always@(posedge clk_i) shift_register <= {shift_register[num_adders - 2 : 0], ap_start};
        assign ap_done = shift_register[num_adders - 1];
        
        genvar i;
        for (i = 0; i < num_adders; i=i+1) begin
            adder_pipeline # (
                .length (i),
                .num_adders (num_adders)
            )
            adder_pipeline_inst (
                .clk_i (clk_i),
                .a_i (a_i[i*16+15:i*16]), 
                .b_i (b_i[i*16+15:i*16]),
                .cin_i (carry_int[i]),
                .out_o (out_o[i*16+15:i*16]),
                .cout_o (carry_int[i+1])
            );
        end
    end
    
    else if(width/16 == 2) begin
        
        wire [16:0] s1;
        reg [15:0] s2 = 0;
        reg [15:0] a_reg = 0, b_reg=0;
        reg dly1 = 0, dly2 = 0;
        
        initial begin
            a_reg = 0;
            b_reg = 0;
            s2 = 0;
            dly1 = 0;
            dly2 = 0;
        end 
        
        adder_16bit add1(
            clk_i,
            a_i[15:0], b_i[15:0],
            cin_i,
            s1[15:0],
            s1[16]
        );
        
        adder_16bit add2(
            clk_i,
            a_reg, b_reg,
            s1[16],
            out_o[31:16],
            out_o[32]
        );
        
        always@(posedge clk_i) begin
            dly1 <= ap_start;
            a_reg <= a_i[31:16];
            b_reg <= b_i[31:16];
            s2 <= s1[15:0];
            dly2 <= dly1;
        end
        assign ap_done = dly2;
        assign out_o[15:0] = s2[15:0];
           
    end
    
    else begin
        reg dly1 = 0;
        initial dly1 = 0;
        adder_16bit add(
            clk_i,
            a_i, b_i,
            cin_i,
            out_o[15:0],
            out_o[16]
        );
        always@(posedge clk_i) dly1 <= ap_start;
        assign ap_done = dly1;
    end
endgenerate


endmodule

// 16-bit adder with integrated, parameterised pipelining
module adder_pipeline # (
    parameter length = 1,
    parameter num_adders = 2
)
(
    input wire clk_i,
    input wire [15:0] a_i, b_i,
    input wire cin_i,
    output wire [15:0] out_o,
    output wire cout_o
);

wire cout_int; // Internal carry between adder cout and carry pipeline input
wire [15:0] a_int,
           b_int,
           out_int;
           
// A input pipeline stages, depends on position of adder in chain         
pipeline # (
    .width (16),
    .length (length)
)
pipeline_a_int (
    .clk_i (clk_i),
    .in_i (a_i),
    .out_o (a_int)
);
// B input pipeline stages, depends on position of adder in chain
pipeline # (
    .width (16),
    .length (length)
)
pipeline_b_int (
    .clk_i (clk_i),
    .in_i (b_i),
    .out_o (b_int)
);
// Instance of 8-bit adder
adder_16bit adder_inst1 (
    .clk_i (clk_i),
    .a_i (a_int),
    .b_i (b_int),
    .cin_i (cin_i),
    .out_o (out_int),
    .cout_o (cout_o)
);
// Output pipeline stages, depends on position of adder in chain
pipeline # (
    .width (16),
    .length (num_adders-length-1)
)
pipeline_out (
    .clk_i (clk_i),
    .in_i (out_int),
    .out_o (out_o)
);
endmodule

// Customisable width and length pipeline stage
module pipeline # (
    parameter width = 16,
    parameter length = 1
)
(
    input wire clk_i,
    input wire [width-1:0] in_i,
    output [width-1:0] out_o
);

wire [width-1:0] pipeline_int [0:length+1];
assign pipeline_int[0] = in_i;
assign out_o = pipeline_int[length];

genvar i;
for (i = 0; i < length; i=i+1) begin
    pipeline_single # (
        .width (width)
    )
    pipeline_inst (
        .clk_i (clk_i),
        .in_i (pipeline_int[i]),
        .out_o (pipeline_int[i+1])
    );
end
endmodule

// Single, customisable width pipeline stage
module pipeline_single # (
    parameter width = 16
)
(
	input wire clk_i,
    input wire [width-1:0] in_i,
    output reg [width-1:0] out_o
);

always@(posedge clk_i) begin
    out_o <= in_i;
end
endmodule

// 16-bit adder
module adder_16bit (
    input wire clk_i,
    input wire [15:0] a_i, b_i,
    input wire cin_i,
    output reg [15:0] out_o,
    output reg cout_o
);

wire [16:0] out_full;
assign out_full = a_i + b_i + cin_i;

always@ (posedge clk_i) begin
    out_o <= out_full[15:0];
    cout_o <= out_full[16];
end
endmodule