
interface count_inte (input bit clk);

    logic       resetn;
    logic       up_down;
    logic       load;
    logic [3:0] data_in;
    logic [3:0] count;

    // Write Driver Clocking Block
    clocking dr_cb@(posedge clk);
        default input #1 output #1;

        output data_in;
       output load;
        output up_down;
                                output resetn;
    endclocking
    // Write Monitor Clocking Block (inputs only!)
    clocking wr_cb@(posedge clk);
        default input #1 output #1;
 input data_in;
       input load;
        input up_down;
                                input resetn;

    endclocking

    // Read Monitor Clocking Block
    clocking rd_cb@(posedge clk);
        default input #1 output #1;

        input count;
    endclocking

    // Modports
    modport DRV_MP  (clocking dr_cb);
    modport WR_MON_MP (clocking wr_cb);
    modport RD_MON_MP (clocking rd_cb);

endinterface
