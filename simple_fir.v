module simple_fir (
    input clk,
    input rst,
    input signed [7:0] x_in,
    output reg signed [15:0] y_out
);

    // 8-tap averaging filter (strong smoothing)
    parameter signed [7:0] h = 1;

    reg signed [7:0] d[0:7]; // 8 delay elements
    integer i;

    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1)
                d[i] <= 0;
            y_out <= 0;
        end else begin
            // shift register
            for (i = 7; i > 0; i = i - 1)
                d[i] <= d[i-1];

            d[0] <= x_in;

            // averaging (sum of 8 samples)
            y_out <= (d[0] + d[1] + d[2] + d[3] +
                      d[4] + d[5] + d[6] + d[7]) >>> 3;
        end
    end

endmodule