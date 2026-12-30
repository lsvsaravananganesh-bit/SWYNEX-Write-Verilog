// SWYNEX VLSI Design Internship - Task 02: Write Verilog
// Combinational logic inferred from the supplied 16-row practice dataset.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    // Output is high only when reset is deasserted and all other
    // control/data inputs are high.
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
