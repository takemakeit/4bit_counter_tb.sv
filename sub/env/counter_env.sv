class count_env;
             virtual count_inte.DRV_MP drv_inte;
                         virtual count_inte.WR_MON_MP wrmon_inte;
                         virtual count_inte.RD_MON_MP rdmon_inte;


                         mailbox #(count_trans) gen2dr = new();
mailbox #(count_trans) rm2sb = new();
mailbox #(count_trans) mon2sb = new();
mailbox #(count_trans) wrm2rm = new();


                         count_gen  gen_h;
                         count_wr_mon wrmon_h;
                         count_rd_mon rdmon_h;

                         count_driver dri_h;

                         count_sb sb_h;
                         count_model mod_h;


                           function new(virtual count_inte.DRV_MP drv_inte,
                                         virtual count_inte.WR_MON_MP wrmon_inte,
                                                                                         virtual count_inte.RD_MON_MP rdmon_inte);
                                                                                         this.drv_inte = drv_inte;
                                                                                         this.wrmon_inte=wrmon_inte;
                                                                                         this.rdmon_inte=rdmon_inte;
                                                                                         endfunction

                                                                                         virtual task build;
                        gen_h = new(gen2dr);

    dri_h = new(drv_inte, gen2dr);

    wrmon_h = new(wrmon_inte, wrm2rm);

    rdmon_h = new(rdmon_inte, mon2sb);

    mod_h = new(wrm2rm, rm2sb);

    sb_h = new(rm2sb, mon2sb,number_op_transaction);

endtask
                                                                                        virtual task reset_duv();
                                                                                        begin
                                                                                        @(drv_inte.dr_cb);
                                                                                        drv_inte.dr_cb.resetn<=1'b0;
                                                                                         repeat(2)
                       @(drv_inte.dr_cb);
                                                                                        drv_inte.dr_cb.resetn<=1'b1;
                                                                                        end
                                                                                        endtask



                                                                                        virtual task start();
                                                                                         gen_h.start();
                                                                                         dri_h.start();
                                                                                         wrmon_h.start();
                                                                                         rdmon_h.start();
                                                                                         mod_h.start();
                                                                                         sb_h.start();
                                                                                        endtask







                                                                                        virtual task stop();
                                                                                        wait(sb_h.DONE.triggered);
                                                                                        endtask : stop

                                                                                        virtual task run();;

        reset_duv();
        start();
        stop();
        sb_h.report();

    endtask

         endclass
~
