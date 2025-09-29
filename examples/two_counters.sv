module two_counters #(parameter WIDTH1 = 8, WIDTH2 = 16) (
            input  logic clk, reset,
            output logic [WIDTH1-1:0] count1,
            output logic [WIDTH2-1:0] count2
        );

    always @(posedge clk) begin
        if (reset) begin
            count1 <= '0;
            count2 <= '0;
        end else begin
            count1 <= adderOut1;
            count2 <= adderOut2;
        end
    end

    vhdlAdder #(.WIDTH(WIDTH1)) a1 (.a(count1), .b(1'b1), .c(adderOut1));
    vhdlAdder #(.WIDTH(WIDTH2)) a2 (.a(count2), .b(1'b1), .c(adderOut2));
    
endmodule