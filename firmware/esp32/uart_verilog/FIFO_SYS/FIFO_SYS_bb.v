
module FIFO_SYS (
	arm_2_esp32_fifo_out_readdata,
	arm_2_esp32_fifo_out_read,
	arm_2_esp32_fifo_out_csr_address,
	arm_2_esp32_fifo_out_csr_read,
	arm_2_esp32_fifo_out_csr_writedata,
	arm_2_esp32_fifo_out_csr_write,
	arm_2_esp32_fifo_out_csr_readdata,
	clk_clk,
	esp32_2_arm_fifo_in_writedata,
	esp32_2_arm_fifo_in_write,
	esp32_2_arm_fifo_in_csr_address,
	esp32_2_arm_fifo_in_csr_read,
	esp32_2_arm_fifo_in_csr_writedata,
	esp32_2_arm_fifo_in_csr_write,
	esp32_2_arm_fifo_in_csr_readdata,
	hps_io_hps_io_uart0_inst_RX,
	hps_io_hps_io_uart0_inst_TX,
	memory_mem_a,
	memory_mem_ba,
	memory_mem_ck,
	memory_mem_ck_n,
	memory_mem_cke,
	memory_mem_cs_n,
	memory_mem_ras_n,
	memory_mem_cas_n,
	memory_mem_we_n,
	memory_mem_reset_n,
	memory_mem_dq,
	memory_mem_dqs,
	memory_mem_dqs_n,
	memory_mem_odt,
	memory_mem_dm,
	memory_oct_rzqin,
	reset_reset_n,
	uart_clock_outclk_clk);	

	output	[31:0]	arm_2_esp32_fifo_out_readdata;
	input		arm_2_esp32_fifo_out_read;
	input	[2:0]	arm_2_esp32_fifo_out_csr_address;
	input		arm_2_esp32_fifo_out_csr_read;
	input	[31:0]	arm_2_esp32_fifo_out_csr_writedata;
	input		arm_2_esp32_fifo_out_csr_write;
	output	[31:0]	arm_2_esp32_fifo_out_csr_readdata;
	input		clk_clk;
	input	[31:0]	esp32_2_arm_fifo_in_writedata;
	input		esp32_2_arm_fifo_in_write;
	input	[2:0]	esp32_2_arm_fifo_in_csr_address;
	input		esp32_2_arm_fifo_in_csr_read;
	input	[31:0]	esp32_2_arm_fifo_in_csr_writedata;
	input		esp32_2_arm_fifo_in_csr_write;
	output	[31:0]	esp32_2_arm_fifo_in_csr_readdata;
	input		hps_io_hps_io_uart0_inst_RX;
	output		hps_io_hps_io_uart0_inst_TX;
	output	[14:0]	memory_mem_a;
	output	[2:0]	memory_mem_ba;
	output		memory_mem_ck;
	output		memory_mem_ck_n;
	output		memory_mem_cke;
	output		memory_mem_cs_n;
	output		memory_mem_ras_n;
	output		memory_mem_cas_n;
	output		memory_mem_we_n;
	output		memory_mem_reset_n;
	inout	[31:0]	memory_mem_dq;
	inout	[3:0]	memory_mem_dqs;
	inout	[3:0]	memory_mem_dqs_n;
	output		memory_mem_odt;
	output	[3:0]	memory_mem_dm;
	input		memory_oct_rzqin;
	input		reset_reset_n;
	output		uart_clock_outclk_clk;
endmodule
