
class addr_gen;
  rand bit [7:0]addr;
  typedef enum{low_range,mid_range,high_range}addr_range;
  rand addr_range addr_val;
  constraint s_addr{
    (addr_val==low_range)->addr inside {[0:15]};
    (addr_val==mid_range)->addr inside {[16:30]};
    (addr_val==high_range)->addr inside {[31:60]};
  }
endclass
module tb;
  initial begin
    addr_gen a=new();
    repeat(10)begin
    assert(a.randomize() with {addr_val==low_range ;});
    $display("low addr generated=%d\n",a.addr);
      assert(a.randomize() with {addr_val==high_range ;});
      $display("high addr generated=%d\n",a.addr);
      assert(a.randomize() with {addr_val==mid_range ;});
      $display("mid addr generated=%d\n",a.addr);
    end
  end
endmodule
