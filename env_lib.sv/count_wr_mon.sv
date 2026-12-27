
class count_wr_mon;

    virtual count_inte.WR_MON_MP wrmon_inte;


                count_trans data2rm;
    count_trans wr_data;



    mailbox #(count_trans) mon2rm;

    // Constructor
    function new(virtual count_inte.WR_MON_MP wrmon_inte,
                 mailbox #(count_trans) mon2rm
                                                                 );

        this.wrmon_inte = wrmon_inte;
        this.mon2rm = mon2rm;

                                this.wr_data=new;

    endfunction


                 // Monitor task
    virtual task monitor();

        @(wrmon_inte.wr_cb);


            wr_data.load = wrmon_inte.wr_cb.load;// acessing by ibterpace directly
            wr_data.up_down                                             = wrmon_inte.wr_cb.up_down;
                                                 wr_data.data_in = wrmon_inte.wr_cb.data_in;
                                                  wr_data.resetn = wrmon_inte.wr_cb.resetn;
               wr_data.display("Data dispaly write monitor");


    endtask


    // Start task
    virtual task start();

        fork
                                        begin
                                @(wrmon_inte.wr_cb);
            forever
            begin

                monitor();


                data2rm = new wr_data;


                mon2rm.put(data2rm);  // To scoreboard

            end
                                                end
        join_none
 endtask

endclass
