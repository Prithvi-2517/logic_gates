`timescale 1ns/1ps

module testbench;

reg A, B;
wire Y_and, Y_or;

// Instantiate AND gate
and_gate uut1 (
    .A(A),
    .B(B),
    .Y(Y_and)
);

// Instantiate OR gate
or_gate uut2 (
    .A(A),
    .B(B),
    .Y(Y_or)
);

initial begin
    // Monitor values
    $monitor("A=%b B=%b | AND=%b OR=%b", A, B, Y_and, Y_or);

    // Test cases
    A = 0; B = 0; #10;
    A = 0; B = 1; #10;
    A = 1; B = 0; #10;
    A = 1; B = 1; #10;

    $stop;
end

endmodule
