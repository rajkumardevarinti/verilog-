`include "async_fifo.v"
module tb;

parameter FIFO_SIZE = 16;
parameter WIDTH = 8;
parameter PTR_WIDTH =$clog2(FIFO_SIZE) ; // 4  --> i.e  16 == 2**4 ;

reg wr_clk,rd_clk,rst,wr_en,rd_en;
reg [WIDTH-1:0] wdata;
wire[WIDTH-1:0] rdata;
wire empty,full,underflow,overflow;

async_fifo dut(wr_clk,rd_clk,rst,wr_en,rd_en,wdata,rdata,empty,full,overflow,underflow);

reg[20*8-1:0]test_case;
integer i,j,k,l;
always #10 wr_clk=~wr_clk;
always #14 rd_clk=~rd_clk;
initial begin 
wr_clk=0;
rd_clk=0;
rst=1;
wr_en=0;
rd_en=0;

#20; 
rst=0;

$value$plusargs("test_case=%s",test_case);


case(test_case)
 "FULL" : begin
     writes(FIFO_SIZE);
	 end


 "OVERFLOW" : begin
   writes(FIFO_SIZE+1);
	 end


 "EMPTY" : begin
    writes(FIFO_SIZE);
	reads(FIFO_SIZE);
	 end


 "UNDERFLOW" : begin

    writes(FIFO_SIZE);
	reads(FIFO_SIZE+1);
     end


 "CONCURRENT" : begin
    fork
       begin
           for(k=0;k<20;k=k+1) begin
	        writes(1);
			#1;
	        end
       end
	   begin 
	         wait(empty==0);
            for(l=0;l<20;l=l+1) begin
	        reads(1);
			#1;
	        end
        end
join
	 end
	
endcase
end

//task for writes
task writes(input integer N) ;begin
      for(i=0;i<N;i=i+1)begin
      @(posedge wr_clk)
          wr_en=1;
      	  wdata=$urandom_range(20,30);
          #2;
	end
      @(posedge wr_clk)
         wr_en=0;
         wdata=0;
end
endtask

//task for reads
task reads(input integer N) ; begin
      for(j=0;j<N;j=j+1) begin
      @(posedge rd_clk)
          rd_en=1;
      	  #2;
	end
      @(posedge rd_clk)
        rd_en=0;
end
endtask 

   
initial begin
#5000;
$finish;
end
endmodule 
