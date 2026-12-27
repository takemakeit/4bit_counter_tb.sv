class count_model;

    count_trans w_data;
                count_trans data2send;

     logic [3:0] rep_count ;

    mailbox #(count_trans) wrmon2rm;

    mailbox #(count_trans) rm2sb;

    // Constructor
    function new(mailbox #(count_trans) wrmon2rm,

                 mailbox #(count_trans) rm2sb);

        this.wrmon2rm = wrmon2rm;
        //this.rd2rm = rd2rm;
        this.rm2sb = rm2sb;
         //rep_count = new;
    endfunction

    // model


   virtual task count_mod(count_trans model_counter);

    if (!model_counter.resetn)
        rep_count =  4'd0;


    else if (model_counter.load)
        rep_count = model_counter.data_in;


    else begin
      case (model_counter.up_down)
    1'b1:
        rep_count = rep_count + 1'b1;


    1'b0:
        rep_count = rep_count - 1'b1;


endcase
        end

    $display($time, " %d - reference model count", rep_count);

endtask : count_mod




virtual task start();
  fork
                begin
                forever
                begin
            wrmon2rm.get(w_data);
        data2send = new w_data;
            count_mod(w_data);


            //data2snd = new();
//w_data.count = rep_count;
              //data2snd.count = rep_count;
               data2send.count = rep_count;

                    rm2sb.put(data2send);





                 end
                 end

                 join_none
                 endtask
                 endclass
//reperence class
