`include "int_ctrl.v"
module tb;
  parameter NUM_PHERI = 16;
  parameter ADDR_WIDTH =$clog2(NUM_PHERI);
  parameter DATA_WIDTH =$clog2(NUM_PHERI);
  parameter PHERI_WIDTH =$clog2(NUM_PHERI);

  reg pclk_i,prst_i,penable_i,pwrite_i;
  reg int_serviced_i;
  reg [ADDR_WIDTH-1:0]paddr_i;
  reg [DATA_WIDTH-1:0]pwdata_i;
  reg [NUM_PHERI-1:0]int_active_i;
  wire [DATA_WIDTH-1:0]prdata_o;
  wire [PHERI_WIDTH-1:0]int_2_service_o;
  wire pready_o,perror_o,int_valid_o;

  int_ctrl dut (pclk_i,prst_i,paddr_i,pwrite_i,pwdata_i,prdata_o,penable_i,pready_o,perror_o,int_valid_o,int_serviced_i,int_2_service_o,int_active_i);

     integer a[15:0];
     integer j,k,num;
	 reg[500:0]testname;
     reg  exist_flag;

     always #5 pclk_i=!pclk_i;
     integer i,seed;

    initial begin
    pclk_i=0;
	prst_i=1;
	penable_i=0;
	pwrite_i=0;
	int_serviced_i=0;
	paddr_i=0;
	pwdata_i=0;
	int_active_i=0;
	seed=101;

	repeat(2)@(posedge pclk_i)begin
     prst_i=0;
	 penable_i=1;
	 $value$plusargs("testname=%s",testname);
	 case(testname)
	  "low_per_low_prio"  :begin 
	                       write();
						   read();
	                      // pwdata_i=i;
						   end

	  "low_per_high_prio" :begin
	                        write1();
							read();
	                       // pwdata_i=NUM_PHERI-1-i;
	                       end
	  "random"            : begin 
	                        random();
							read();
	                        //pwdata_i=a[i];
	                        end
     endcase

	 int_active_i=$random(seed);  
	 #500;
	 $finish;
	end
  end

  always@(posedge int_valid_o)begin
   #20;
   int_active_i[int_2_service_o]=0;
   int_serviced_i=#2 1;
   @(posedge pclk_i)
   int_serviced_i =0;
  end

    //lplp 
  task write(); begin
      for(i=0;i<NUM_PHERI;i=i+1)begin
         @(posedge pclk_i)
         penable_i=1;
		 pwrite_i=1;
		 paddr_i=i;
		 pwdata_i=i;
		 wait(pready_o);
	  end
	     @(posedge pclk_i)
         penable_i=0;
		 pwrite_i=0;
		 paddr_i=0;
		 pwdata_i=0;
       
    end
  endtask

//lphp
  task write1(); begin
      for(i=0;i<NUM_PHERI;i=i+1)begin
         @(posedge pclk_i)
         penable_i=1;
		 pwrite_i=1;
		 paddr_i=i;
		 pwdata_i=NUM_PHERI-1-i;
		 wait(pready_o);
	  end
	     @(posedge pclk_i)
         penable_i=0;
		 pwrite_i=0;
		 paddr_i=0;
		 pwdata_i=0;
       
    end
  endtask
     


  task read();begin
    for(i=0;i<NUM_PHERI;i=i+1)begin
         @(posedge pclk_i)
		  penable_i=1;
		  pwrite_i=0;
		  paddr_i=i;
		  wait(pready_o);
    end
	    @(posedge pclk_i)
		  penable_i=0;
		  paddr_i=0;
  end
  endtask
  
  //random
  task random();begin
   for(j=0;j<=NUM_PHERI-1;)begin
	   num=$urandom_range(0,NUM_PHERI-1);
	     exist_flag=0;
	    for(k=0;k<j;k=k+1)begin
		   if(a[k]==num)begin
		     exist_flag=1;
			  k=j;
		   end
		end
		if(exist_flag==0)begin
		  a[j]=num;
		   j=j+1;
		end
	 end 

	 for(i=0;i<NUM_PHERI;i=i+1)begin
         @(posedge pclk_i)
         penable_i=1;
		 pwrite_i=1;
		 paddr_i=i;
		 pwdata_i=a[i];
		 wait(pready_o);
	  end
	     @(posedge pclk_i)
         penable_i=0;
		 pwrite_i=0;
		 paddr_i=0;
		 pwdata_i=0;
     end
  endtask

 
endmodule

