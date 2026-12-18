// and_gate_ctrl.v - small synthesizable combinational module (synthetic practice case)
// out = 1 only when reset is NOT active, enable is on, and input_a and input_b are both 1.
module and_gate_ctrl (
    input  wire reset,    // active-high, overrides everything
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    assign out = ~reset & enable & input_a & input_b;
endmodule
