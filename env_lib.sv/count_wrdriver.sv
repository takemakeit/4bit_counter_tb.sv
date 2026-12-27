class count_driver;

    virtual count_inte.DRV_MP dr_inte;

    count_trans data2duv;

    mailbox #(count_trans) gen2dr;

    // Constructor
    function new(virtual count_inte.DRV_MP dr_inte,
                 mailbox #(count_trans) gen2dr);

        this.dr_inte = dr_inte;
        this.gen2dr = gen2dr;

    endfunction


    // Drive task
    virtual task drive();

        @(dr_inte.dr_cb);

        dr_inte.dr_cb.resetn       <= data2duv.resetn;
        dr_inte.dr_cb.load      <= data2duv.load;
        dr_inte.dr_cb.up_down <= data2duv.up_down;
        dr_inte.dr_cb.data_in   <= data2duv.data_in;
 data2duv.display("WRITE DRIVER");

    $display("%0t data2duv.resetn= %0d,data2duv.load= %0d,data2duv.up_down= %0d,data2duv.data_in = %0d",$time, data2duv.resetn,data2duv.load,data2duv.up_down,data2duv.data_in);
       endtask


    // Start task
    virtual task start();

        fork
            forever
            begin
                gen2dr.get(data2duv);
                drive();//drive becz u r calling task drive hereu
            end
        join_none

    endtask

endclass
~
