`timescale 1ns/1ps

module tb_simple_fir;

    reg clk;
    reg rst;
    reg signed [7:0] x_in;
    wire signed [15:0] y_out;

    // Instantiate FIR
    simple_fir uut (
        .clk(clk),
        .rst(rst),
        .x_in(x_in),
        .y_out(y_out)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    integer i;

    // Predefined sine wave values
    reg signed [7:0] sine [0:31];

    initial begin
        sine[0]=0;   sine[1]=25;  sine[2]=48;  sine[3]=67;
        sine[4]=80;  sine[5]=90;  sine[6]=95;  sine[7]=90;
        sine[8]=80;  sine[9]=67;  sine[10]=48; sine[11]=25;
        sine[12]=0;  sine[13]=-25; sine[14]=-48; sine[15]=-67;
        sine[16]=-80; sine[17]=-90; sine[18]=-95; sine[19]=-90;
        sine[20]=-80; sine[21]=-67; sine[22]=-48; sine[23]=-25;
        sine[24]=0;  sine[25]=25;  sine[26]=48;  sine[27]=67;
        sine[28]=80; sine[29]=90;  sine[30]=95;  sine[31]=90;
    end

    initial begin
        // Initialize
        rst = 1;
        x_in = 0;

        #20 rst = 0;

        // Apply sine wave
        for (i = 0; i < 32; i = i + 1) begin
            #10 x_in = sine[i];
        end

        #100 $finish;
    end

endmodule