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
        input [7:0] case_id;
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

    initial begin
        pass_count=0; fail_count=0;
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

        // Unknown input test: with other conditions true, X propagates.
        reset=0; enable=1; input_a=1'bx; input_b=1;
        #5;
        if ((^output_y) === 1'bx) begin
            $display("PASS MISSING_INPUT expected=X observed=X");
            pass_count=pass_count+1;
        end else begin
            $display("FAIL MISSING_INPUT expected=X observed=%b",output_y);
            fail_count=fail_count+1;
        end

        $display("TOTAL PASS=%0d FAIL=%0d",pass_count,fail_count);
        if (fail_count==0) $display("RESULT: ALL TESTS PASSED");
        else $display("RESULT: TESTS FAILED");
        $finish;
    end
endmodule
