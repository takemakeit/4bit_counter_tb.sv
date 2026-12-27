class count_gen;

  count_trans gen_trans_h;
  count_trans data2send;

  mailbox #(count_trans) gen2dr; // Given to write driver
  int number_op_transaction;

  // Constructor
  function new(mailbox #(count_trans) gen2dr,
               int number_op_transaction = 20);
    this.gen2dr                = gen2dr;
    this.number_op_transaction = number_op_transaction;
    gen_trans_h                = new();
  endfunction

  // Start task
  virtual task start();
    fork
      begin
        for (int i = 0; i < number_op_transaction; i++) begin
          if (i == 0)
            assert(gen_trans_h.randomize() with { resetn == 0; });
          else
            assert(gen_trans_h.randomize());

          gen_trans_h.trans_id = i;
          data2send            = new gen_trans_h;
          gen2dr.put(data2send);
        end
      end
    join_none
  endtask

endclass
