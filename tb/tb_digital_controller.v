`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer pass_count, fail_count;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    task check_case;
        input [8*24-1:0] case_id;
        input r, en, a, b, expected;
        begin
            reset=r; enable=en; input_a=a; input_b=b;
            #5;
            if (output_y === expected) begin
                $display("PASS %0s expected=%b observed=%b",case_id,expected,output_y);
                pass_count=pass_count+1;
            end else begin
                $display("FAIL %0s expected=%b observed=%b",case_id,expected,output_y);
                fail_count=fail_count+1;
            end
        end
    endtask

    task check_unknown;
        input [8*24-1:0] case_id;
        input a_value;
        begin
            reset=0; enable=1; input_a=a_value; input_b=1;
            #5;
            if (output_y === 1'bx) begin
                $display("PASS %0s expected=X observed=X",case_id);
                pass_count=pass_count+1;
            end else begin
                $display("FAIL %0s expected=X observed=%b",case_id,output_y);
                fail_count=fail_count+1;
            end
        end
    endtask

    initial begin
        pass_count=0; fail_count=0;

        // Exhaustive replay of all 16 supplied practice-data.csv records.
        check_case("T01",0,0,0,0,0);
        check_case("T02",0,0,0,1,0);
        check_case("T03",0,0,1,0,0);
        check_case("T04",0,0,1,1,0);
        check_case("T05",0,1,0,0,0);
        check_case("T06",0,1,0,1,0);
        check_case("T07",0,1,1,0,0);
        check_case("T08",0,1,1,1,1);
        check_case("T09",1,0,0,0,0);
        check_case("T10",1,0,0,1,0);
        check_case("T11",1,0,1,0,0);
        check_case("T12",1,0,1,1,0);
        check_case("T13",1,1,0,0,0);
        check_case("T14",1,1,0,1,0);
        check_case("T15",1,1,1,0,0);
        check_case("T16",1,1,1,1,0);

        // Missing/unknown input case: X is not silently replaced by 0.
        check_unknown("MISSING_INPUT",1'bx);

        // Constraint violation: inputs are specified as binary 0/1;
        // Z is deliberately injected and should propagate as unknown X.
        check_unknown("CONSTRAINT_VIOLATION",1'bz);

        $display("TOTAL PASS=%0d FAIL=%0d",pass_count,fail_count);
        if (fail_count==0) $display("RESULT: ALL TESTS PASSED");
        else $display("RESULT: TESTS FAILED");
        $finish;
    end
endmodule
