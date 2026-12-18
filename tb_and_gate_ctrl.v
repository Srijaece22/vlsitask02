`timescale 1ns/1ps
module tb_and_gate_ctrl;
    reg reset, enable, input_a, input_b;
    wire out;
    reg expected;
    integer i, errors;

    and_gate_ctrl dut (.reset(reset), .enable(enable),
                       .input_a(input_a), .input_b(input_b), .out(out));

    initial begin
        errors = 0;
        // Part 1: all 16 rows of practice-data.csv (T01..T16)
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            expected = (i == 7);
            #1;
            if (out === expected)
                $display("T%02d reset=%b enable=%b a=%b b=%b expected=%b observed=%b PASS", i+1, reset, enable, input_a, input_b, expected, out);
            else begin
                $display("T%02d reset=%b enable=%b a=%b b=%b expected=%b observed=%b FAIL", i+1, reset, enable, input_a, input_b, expected, out);
                errors = errors + 1;
            end
        end

        // V01: normal case
        {reset, enable, input_a, input_b} = 4'b0111; #1;
        $display("V01 normal: expected=1 observed=%b", out);

        // V02: missing input (input_b unconnected)
        reset = 0; enable = 1; input_a = 1; input_b = 1'bz; #1;
        $display("V02 missing input_b: expected=x observed=%b", out);

        // V03: constraint violation (reset=1 with everything else 1)
        {reset, enable, input_a, input_b} = 4'b1111; #1;
        $display("V03 reset priority: expected=0 observed=%b", out);

        $display("Total errors in 16-row check: %0d", errors);
        $finish;
    end
endmodule
