module int_ctrl(pclk_i,prst_i,paddr_i,pwrite_i,pwdata_i,prdata_o,penable_i,pready_o,perror_o,int_valid_o,int_serviced_i,int_2_service_o,int_active_i);
  parameter NUM_PHERI = 16;
  parameter ADDR_WIDTH =$clog2(NUM_PHERI);
  parameter DATA_WIDTH =$clog2(NUM_PHERI);
  parameter PHERI_WIDTH =$clog2(NUM_PHERI);

  parameter S0_IDLE      =3'b001;
  parameter S1_INT_GIVEN =3'b010;
  parameter S2_WAITING_FOR_SERVICE=3'b100;

  input pclk_i,prst_i,penable_i,pwrite_i;
  input int_serviced_i;
  input [ADDR_WIDTH-1:0]paddr_i;
  input [DATA_WIDTH-1:0]pwdata_i;
  input [NUM_PHERI-1:0]int_active_i;
  output reg [DATA_WIDTH-1:0]prdata_o;
  output reg[PHERI_WIDTH-1:0]int_2_service_o;
  output reg pready_o,perror_o,int_valid_o;

  integer i;
  reg [PHERI_WIDTH-1:0] prio_reg [NUM_PHERI-1:0];
  reg [2:0]ps,ns;
  reg fm_flag;
  reg [PHERI_WIDTH-1:0]highest_prio_int;
  reg [PHERI_WIDTH-1:0]current_high_prio;

  always@(posedge pclk_i)begin
    if(prst_i)begin
       prdata_o=0;
	   pready_o=0;
	   perror_o=0;
	   int_valid_o=0;
	   for(i=0;i<NUM_PHERI;i=i+1) int_2_service_o=0;
       fm_flag=1;
	   highest_prio_int=0;
	   current_high_prio=0;
	   ps=S0_IDLE;
	   ns=S0_IDLE;
	end
	else 
	   if(penable_i)begin
          pready_o=1;
		   if(pwrite_i)
               prio_reg[paddr_i]=pwdata_i;
		   else
			   prdata_o=prio_reg[paddr_i];
	   end
	   else
	       pready_o=0;
  end

  always@(ns)begin
     ps=ns;
  end

  always@(posedge pclk_i)begin
  if(prst_i ==0)begin
    case(ps)

	S0_IDLE :begin
	           if(int_active_i !=0)begin
			     ns = S1_INT_GIVEN;
				 fm_flag= 1;
               end
	         end

	S1_INT_GIVEN :begin 
	                for(i=0;i<NUM_PHERI-1;i=i+1)begin
                        if(int_active_i[i] ==1)begin
                             if(fm_flag ==1)begin
							     fm_flag =0;
								 current_high_prio=prio_reg[i];
								 highest_prio_int=i;
							 end
							 else begin
							    if(current_high_prio < prio_reg[i])begin
								 current_high_prio=prio_reg[i];
								 highest_prio_int=i;
								end
							 end
						end
				    end
                    int_2_service_o=highest_prio_int; //giving highest prio interrupt to proc
					int_valid_o=1;                    //telling that given interruot is valid
					ns=S2_WAITING_FOR_SERVICE;
				  end

	S2_WAITING_FOR_SERVICE : begin
                               if(int_serviced_i==1)begin
							       current_high_prio=0;        // resetting to 0 since,the processer servied the interrupt
								   int_2_service_o=0;  
								   int_valid_o=0;
					   		        if(int_active_i !=0)begin
					   		  	     ns=S1_INT_GIVEN;
									 fm_flag=1;
									end
					   		        else
					   		  	     ns=S0_IDLE;
					   		   end
	                         end
	
    endcase
  end
 end
endmodule





