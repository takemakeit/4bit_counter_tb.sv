class count_rd_mon;

    virtual count_inte.RD_MON_MP rdmon_inte;

    //count_trans data2rm;
    count_trans data2sb;
    count_trans rd_data;

    //mailbox #(count_trans) mon2rm;
    mailbox #(count_trans) mon2sb;

    // Constructor
    function new(virtual count_inte.RD_MON_MP rdmon_inte,
                 //mailbox #(count_trans) mon2rm,
                 mailbox #(count_trans) mon2sb);

        this.rdmon_inte= rdmon_inte;
        //this.mon2rm = mon2rm;
        this.mon2sb = mon2sb;

        this.rd_data = new();

    endfunction

    // Monitor task
    virtual task monitor();

        @(rdmon_inte.rd_cb);

        // Wait por read operation

              rd_data.count = rdmon_inte.rd_cb.count;
                                                         rd_data.display("Data dispaly read monitor");
                                                        $display("%0t read monitor = %0d", $time, rd_data.count);
    endtask

    // Start task
    virtual task start();

        fork
        begin
repeat(2) @(rdmon_inte.rd_cb);
    forever
            begin

                monitor();

                //data2rm = new rdata;
                data2sb = new rd_data;

                //mon2rm.put(data2rm);  // To reperence model
                mon2sb.put(data2sb);  // To scoreboard
end

            end
        join_none

    endtask

endclass
