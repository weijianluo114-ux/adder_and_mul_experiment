`timescale 1ns / 1ps
module add_32_skip_pipeline_tb #(
    parameter width = 32  // Parameterized bit width
);

    reg     [width-1:0] A;  // Input A
    reg     [width-1:0] B;  // Input B
    reg                 cin;  // Carry input
    wire                cout;  // Carry output
    wire    [width-1:0] S;  // Sum output
    reg     [  width:0] golden_result;  // Store the golden design calculation result {cout, S}
    reg     [  width:0] module_result;  // Store the output from the module under test {cout, S}
    reg                 clk;
    integer             passed_tests = 0;  // Count of passed tests
    integer             total_tests = 10;  // Total number of tests

    // initial $sdf_annotate("C_Skip_A_32bit.sdf",  C_Skip_A_instance);
    // Instantiate C_Skip_A_32bit module

    /******************************* 时序逻辑 ***********************************/
    always #5 clk <= ~clk;

    /******************************* 仿真过程 ***********************************/
    initial begin
        // Initialize input signals
        $display("Starting testbench...");
        clk = 0;
        A   = 0;
        B   = 0;
        cin = 0;
        #100;
        // Test different input combinations
        repeat (total_tests) begin
            A = $urandom;  // Generate random input A with width bits
            B = $urandom;  // Generate random input B with width bits
            cin = $urandom % 2;  // Random carry input

            // Calculate the golden design result
            golden_result = A + B + cin;

            // Wait for calculation results
            #20;

            // Combine module output
            module_result = {cout, S};

            // Output test data
            $display("A=%b, B=%b, cin=%b => golden={%b}, module={%b}", A, B, cin, golden_result, module_result);

            // Verify results
            if (module_result !== golden_result) begin
                $display("Mismatch! Expected {%b}, got {%b}", golden_result, module_result);
            end else begin
                $display("Test passed.");
                passed_tests = passed_tests + 1;  // Increment pass count
            end
        end

        // Output test pass rate
        $display("Testbench completed.");
        $display("Passed tests: %d/%d", passed_tests, total_tests);
        $display("Pass rate: %0.2f%%", (passed_tests * 100.0) / total_tests);
        #10;
        $finish;
    end

    /******************************* 模块例化 ***********************************/
    add_32_skip_pipeline add_32_skip_pipeline_inst (
        .clk (clk),
        .A   (A),    // Connect input A
        .B   (B),    // Connect input B
        .cin (cin),  // Connect carry input
        .S   (S),    // Connect sum output
        .cout(cout)  // Connect carry output
        //      .p_1_32(),        // Connect propagate signal
        //      .g_1_32()         // Connect generate signal
    );

endmodule
