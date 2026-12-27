class count_sb;
event DONE;

int rep_data = 0;
int rm_data = 0;
int data_verified = 0;
    int no_op_trans   = 0;


count_trans r_data;
count_trans sb_data;
count_trans cov_data;


mailbox #(count_trans) rep2sb;//rep model to cb
mailbox #(count_trans) rdm2sb;//rd mon to sb
//mailbox #(count_trans) wrm2sb;

                  covergroup mem_coverage;
                            option.per_instance = 1;

         DATA: coverpoint cov_data.data_in iff (cov_data.resetn){
          bins zero [] ={0};
                 bins low[] = {[2:3]};
                bins mid []= {[4:6]};
                bins high []= {[7:15]};
}
       LOAD: coverpoint cov_data.load iff (cov_data.resetn){
                bins zero  ={0};
                 bins low = {1};

                 }
        UP_DOWN: coverpoint cov_data.up_down iff (cov_data.resetn){
                         bins low={0};
                         bins high={1};
}
        RST :coverpoint cov_data.resetn{
                                         bins low={0};
                                         bins high={1};
                                                 }
         COUNT: coverpoint cov_data.count iff (cov_data.resetn){
                 bins low[]={[0:5]};
                 bins high[]={[6:15]};}
        cp_wrp: coverpoint cov_data.count iff (cov_data.resetn){
bins wr_up = (15 => 0);
bins wr_down = (0 => 15);
                         }
                LOADXUP_DOWN:cross LOAD,UP_DOWN;
            UP_DOWNXCOUNT:cross UP_DOWN,COUNT;


endgroup : mem_coverage




function new(mailbox #(count_trans) rep2sb,
             mailbox #(count_trans) rdm2sb,

 int no_op_trans = 0);

    this.rep2sb = rep2sb;
    this.rdm2sb = rdm2sb;

    this.no_op_trans = no_op_trans;

    mem_coverage = new();

    r_data = new();
    sb_data = new();
    cov_data = new();

endfunction : new

virtual task check(count_trans rc_data,r_data);

    if (r_data.count === rc_data.count)begin
        $display("DATA MATCHED");
//       data_verified++;
        end
else  begin
    $display("DATA MISMATCH: Expected=%0d Actual=%0d",
                     r_data.count, rc_data.count);
  r_data.display("rep_data");
  rc_data.display("receved value");
$finish;
// data_verified++;
        end
 data_verified++;
        // Sample coverage
//        cov_data = rc_data;
         mem_coverage.sample();

        if (rm_data >= no_op_trans) begin
            -> DONE;
        end

    endtask : check


    // Start task
    virtual task start();

        fork
            begin
                forever begin

                    rep2sb.get(r_data);
                    rep_data++;

                    rdm2sb.get(sb_data);
                    rm_data++;
                         cov_data =new r_data;
                          cov_data.count = sb_data.count;
                    check(sb_data,r_data);

                end
            end
        join_none

    endtask : start


    // Report function
    virtual function void report();

        $display("--------------- SCOREBOARD REPORT ---------------");

        $display("data_expected = %0d data_generated = %0d data_verified = %0d",
                 rm_data, rep_data, data_verified);

        $display("--------------------------------------------------");

    endfunction : report

endclass
~
~
~
~
~
