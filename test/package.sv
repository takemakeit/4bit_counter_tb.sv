package count_pkg;

           int number_op_transaction = 1;

                 `include "counter_transaction.sv"

                 `include "counter_generator.sv"
                 `include "counter_writr_driver.sv"

                 `include "counter_write_mon.sv"

                 `include "counter_read_mon.sv"

                   `include "counter_reperence.sv"

                 `include "counter_scoreboard.sv"

                 `include "counter_env.sv"

                 `include "test.sv"
                 endpackage : count_pkg
