class pkt;
  randc bit [7:0]addr;
  rand bit [7:0]data;
  rand bit wr;
  constraint addr_range{addr inside{[0:15]};}
  constraint data_range{data inside {[16:255]};}
  constraint wr_val{{wr inside{1}};}
endclass
module tb;
  initial begin
  pkt p=new();
    repeat(18)begin
    p.randomize();
    $display("addr=%d data=%d write=%d",p.addr,p.data,p.wr);
  end
  end
endmodule
