
class test;

    virtual count_inte.DRV_MP  dr_inte;
    virtual count_inte.WR_MON_MP wrmon_inte;
    virtual count_inte.RD_MON_MP rdmon_inte;

    count_env env_h;

    // Constructor
    function new(
        virtual count_inte.DRV_MP  dr_inte,
        virtual count_inte.WR_MON_MP wrmon_inte,
        virtual count_inte.RD_MON_MP rdmon_inte
    );

        this.dr_inte = dr_inte;
        this.wrmon_inte = wrmon_inte;
        this.rdmon_inte = rdmon_inte;

        env_h = new(dr_inte, wrmon_inte, rdmon_inte);

    endfunction

    // Build and Run
   virtual task build();

//

        env_h.build();

                                endtask
                                 virtual task run();
        env_h.run();
endtask
  endclass
