`timescale 1ns/1ps

module tb_logic_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer i;
    reg expected;

    logic_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $display("reset enable input_a input_b | expected observed");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #1;
            expected = (~reset) & enable & input_a & input_b;
            $display("  %b      %b      %b      %b   |    %b        %b",
                     reset, enable, input_a, input_b, expected, output_y);
            if (output_y !== expected) begin
                $display("FAIL at vector %0d", i);
                $finish;
            end
        end
        $display("PASS: all 16 binary input combinations checked.");
        $finish;
    end
endmodule
