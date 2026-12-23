module test_bench ();
reg Hclk,Hresetn;
wire [31:0]Haddr,Hwdata,Hrdata,Paddr,Pwdata,Pwdataout,Paddrout,Prdata;
wire [1:0] Hresp,Htrans;
wire [2:0]Pselx,Pselout;
wire Hreadyout,Hwrite,Hreadyin,Penable,Pwriteout,Penableout;

	AHB_master ahb(Hclk,Hresetn,Hreadyout,Hresp,Hrdata,Hwrite,Hreadyin,Htrans,Haddr,Hwdata);

APB_Interface apb(Pwrite,Penable,Pselx,Pwdata,Paddr,Pwriteout,Penableout,Pselout,Pwdataout,Paddrout,Prdata);

Bridge_top bridge(Hclk,Hresetn,Hwrite,Hreadyin,Hwdata,Haddr,Prdata,Htrans,Pwrite,Penable,Hreadyout,Pselx,Paddr,Pwdata,Hrdata);

initial
begin
 Hclk=1'b0;
 forever #10 Hclk=~Hclk;
 end
  
 task reset();
 begin
	@(negedge Hclk);
	  Hresetn=1'b0;
	@(negedge Hclk);
	  Hresetn=1'b1;
 end 
 endtask

initial $monitor("t=%0t sel=%b en=%b wr=%b paddr=%h pwdata=%h hrdata=%h ready=%b",$time,Pselx,Penable,Pwrite,Paddr,Pwdata,Hrdata,Hreadyout);
initial
 begin
  reset;
  //ahb.single_write();
  //ahb.burst_write();
  ahb.single_read();
#200 $finish;
 end
endmodule
