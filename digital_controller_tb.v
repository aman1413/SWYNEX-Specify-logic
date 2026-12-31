`timescale 1ns/1ps

module digital_controller_tb;

    reg  clk;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire y_out;

    integer i;
    integer pass_count = 0;
    integer fail_count = 0;
    reg expected;

    // Instantiate DUT
    digital_controller dut (
        .clk     (clk),
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .y_out   (y_out)
    );

    // 10 ns clock (100 MHz)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $display("-------------------------------------------------------------------------");
        $display("case_id | reset | enable | input_a | input_b | expected | observed | status");
        $display("-------------------------------------------------------------------------");

        // Test all 16 combinations (T01 to T16)
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            expected = (~reset) & enable & input_a & input_b;

            @(posedge clk);
            #1;

            if (y_out === expected) begin
                pass_count = pass_count + 1;
                $display("  T%02d   |   %b   |   %b    |    %b    |    %b    |    %b     |    %b     |  PASS",
                         i+1, reset, enable, input_a, input_b, expected, y_out);
            end else begin
                fail_count = fail_count + 1;
                $display("  T%02d   |   %b   |   %b    |    %b    |    %b    |    %b     |    %b     |  FAIL",
                         i+1, reset, enable, input_a, input_b, expected, y_out);
            end
        end

        // Extra Validation Case: Missing / Unknown Input (input_a = x)
        reset = 1'b0; enable = 1'b1; input_a = 1'bx; input_b = 1'b1;
        @(posedge clk);
        #1;
        $display("-------------------------------------------------------------------------");
        $display("SYN-01 (Unknown/Missing input_a = x): observed y_out = %b (expect 0)", y_out);

        // Summary
        $display("-------------------------------------------------------------------------");
        $display("TOTAL PASSED: %0d / 16 | FAILED: %0d", pass_count, fail_count);
        $display("-------------------------------------------------------------------------");

        $stop;
    end

endmodule