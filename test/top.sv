module top;

    import count_pkg::*;

    bit clock;

    // Interface instance
    count_inte DUV_INTE(clock);
    test t_h;
    // DUT instance
     up_down_counter dut (
        .clk     (clock),
        .data_in   (DUV_INTE.data_in),
        .load      (DUV_INTE.load),
        .direction (DUV_INTE.up_down),
        .reset     (DUV_INTE.resetn),
        .count     (DUV_INTE.count),
 .data_out  ()
    );

    // Clock generation
    initial begin
     `ifdef VCS
      $fsdbDumpvars(0,top);
   `endif
   forever #10 clock = ~clock;
    end

    // Test execution
    initial begin

        if ($test$plusargs("TEST1")) begin

            t_h = new(
                DUV_INTE,
                DUV_INTE,
                DUV_INTE
            );
          number_op_transaction = 1;
            t_h.build();
                                                 t_h.run();
                                                 $finish;

                                                 end


        end

//initial $monitor("%0t DUT sees: reset=%b load=%b dir=%b din=%0d count=%0d",
  //               $time, dut.reset, dut.load, dut.direction, dut.data_in, dut.count);

endmodule
