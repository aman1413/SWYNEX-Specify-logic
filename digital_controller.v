`timescale 1ns/1ps

module digital_controller (
    input  wire clk,
    input  wire reset,     // Active-high reset (highest priority)
    input  wire enable,    // Active-high enable
    input  wire input_a,
    input  wire input_b,
    output reg  y_out      // Controller output
);

    // Synchronous logic: Y = (~reset) & enable & input_a & input_b
    always @(posedge clk) begin
        if (reset) begin
            y_out <= 1'b0;
        end else if (enable && input_a && input_b) begin
            y_out <= 1'b1;
        end else begin
            y_out <= 1'b0;
        end
    end

endmodule