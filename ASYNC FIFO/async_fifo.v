module async_fifo(wr_clk,rd_clk,rst,wr_en,rd_en,wdata,rdata,empty,full,overflow,underflow);
   parameter FIFO_SIZE=16;
   parameter WIDTH=8;
   parameter PTR_WIDTH=$clog2(FIFO_SIZE);
   
   input wr_clk,rd_clk,rst,wr_en,rd_en;
   input [WIDTH-1:0] wdata;
   output reg [WIDTH-1:0]rdata;
   output reg empty,full,overflow,underflow;
   
   reg [WIDTH-1:0]fifo[FIFO_SIZE-1:0];
   reg [PTR_WIDTH-1:0] wr_ptr,rd_ptr,wr_ptr_rd_clk,rd_ptr_wr_clk;
   reg wr_toggle_rd_clk,rd_toggle_wr_clk,wr_toggle,rd_toggle;
   
   integer i;
   
   always @(posedge wr_clk) begin
     if(rst) begin
       rdata=0;
       empty=1;
       full=0;
       underflow=0;
       overflow =0;
       wr_ptr =0;
       rd_ptr =0;
       wr_ptr_rd_clk =0;
       wr_toggle=0;
       rd_toggle=0;
	   rd_ptr_wr_clk=0;
	   rd_toggle_wr_clk=0;
	   wr_toggle_rd_clk=0;
       for(i=0;i<FIFO_SIZE;i=i+1) fifo[i]=0;
       end

	 else begin
	  if(wr_en ==1) begin 
	      if(full==1) overflow=1;
	      else begin
	         overflow=0;
		     fifo[wr_ptr]=wdata;
			 //empty=0;
		     if(wr_ptr == FIFO_SIZE-1) begin
		       wr_ptr =0;
			   wr_toggle = ~wr_toggle;
           end
         else wr_ptr = wr_ptr+1;
     end
   end
 end
end

 always @(posedge rd_clk) begin
  if (rst==0) begin
    if(rd_en==1) begin
      if(empty == 1)  underflow=1;
	    else begin
	       underflow=0;
           rdata = fifo[rd_ptr];
		   if(rd_ptr == FIFO_SIZE-1) begin
		       rd_ptr =0;
			   rd_toggle = ~rd_toggle;
           end
         else rd_ptr = rd_ptr+1;
   end
   end
 end
end

always@(posedge wr_clk) begin
   rd_ptr_wr_clk = rd_ptr;
   rd_toggle_wr_clk = rd_toggle;
  end

always@(posedge rd_clk) begin
   wr_ptr_rd_clk = wr_ptr;
   wr_toggle_rd_clk = wr_toggle;
  end

  always@(*) begin
    if(wr_ptr_rd_clk == rd_ptr &&  wr_toggle_rd_clk == rd_toggle ) empty =1;
	else empty =0;
	end
   always@(*) begin
    if(wr_ptr == rd_ptr_wr_clk &&  wr_toggle != rd_toggle_wr_clk )  full=1;
	else full =0;
	end

endmodule 




