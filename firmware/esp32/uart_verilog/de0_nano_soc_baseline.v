//--------------------------------------------------------------------------//
// Title:        de0_nano_soc_baseline.v                                       //
// Rev:          Rev 0.1                                                    //
// Last Revised: 09/14/2015                                                 //
//--------------------------------------------------------------------------//
// Description: Baseline design file contains DE0 Nano SoC    				 //
//              Board pins and I/O Standards.                               //
//--------------------------------------------------------------------------//
//Copyright 2015 Altera Corporation. All rights reserved.  Altera products
//are protected under numerous U.S. and foreign patents, maskwork rights,
//copyrights and other intellectual property laws.
//                 
//This reference design file, and your use thereof, is subject to and
//governed by the terms and conditions of the applicable Altera Reference
//Design License Agreement.  By using this reference design file, you
//indicate your acceptance of such terms and conditions between you and
//Altera Corporation.  In the event that you do not agree with such terms and
//conditions, you may not use the reference design file. Please promptly                         
//destroy any copies you have made.
//
//This reference design file being provided on an "as-is" basis and as an
//accommodation and therefore all warranties, representations or guarantees
//of any kind (whether express, implied or statutory) including, without
//limitation, warranties of merchantability, non-infringement, or fitness for
//a particular purpose, are specifically disclaimed.  By making this
//reference design file available, Altera expressly does not recommend,
//suggest or require that this reference design file be used in combination 
//with any other product not provided by Altera
//----------------------------------------------------------------------------

//Group Enable Definitions
//This lists every pinout group
//Users can enable any group by uncommenting the corresponding line below:
//`define enable_ADC
//`define enable_ARDUINO
`define enable_GPIO0
//`define enable_GPIO1
`define enable_HPS

module de0_nano_soc_baseline(


	//////////// CLOCK //////////
	input 		          		CLOCK_50,
	input 		          		CLOCK2_50,
	input 		          		CLOCK3_50,

`ifdef enable_ADC
	//////////// ADC //////////
	/* 3.3-V LVTTL */
	output		          		ADC_CONVST,
	output		          		ADC_SCLK,
	output		          		ADC_SDI,
	input 		          		ADC_SDO,
`endif
	
`ifdef enable_ARDUINO
	//////////// ARDUINO ////////////
	/* 3.3-V LVTTL */
	inout					[15:0]	ARDUINO_IO,
	inout								ARDUINO_RESET_N,
`endif
	
`ifdef enable_GPIO0
	//////////// GPIO 0 ////////////
	/* 3.3-V LVTTL */
	inout				[35:0]		GPIO_0,
`endif

`ifdef enable_GPIO1	
	//////////// GPIO 1 ////////////
	/* 3.3-V LVTTL */
	inout				[35:0]		GPIO_1,
`endif

`ifdef enable_HPS
	//////////// HPS //////////
	/* 3.3-V LVTTL */
	inout 		          		HPS_CONV_USB_N,
	
	/* SSTL-15 Class I */
	output		    [14:0]		HPS_DDR3_ADDR,
	output		     [2:0]		HPS_DDR3_BA,
	output		          		HPS_DDR3_CAS_N,
	output		          		HPS_DDR3_CKE,
	output		          		HPS_DDR3_CS_N,
	output		     [3:0]		HPS_DDR3_DM,
	inout 		    [31:0]		HPS_DDR3_DQ,
	output		          		HPS_DDR3_ODT,
	output		          		HPS_DDR3_RAS_N,
	output		          		HPS_DDR3_RESET_N,
	input 		          		HPS_DDR3_RZQ,
	output		          		HPS_DDR3_WE_N,
	/* DIFFERENTIAL 1.5-V SSTL CLASS I */
	output		          		HPS_DDR3_CK_N,
	output		          		HPS_DDR3_CK_P,
	inout 		     [3:0]		HPS_DDR3_DQS_N,
	inout 		     [3:0]		HPS_DDR3_DQS_P,
	
	/* 3.3-V LVTTL */
	output		          		HPS_ENET_GTX_CLK,
	inout 		          		HPS_ENET_INT_N,
	output		          		HPS_ENET_MDC,
	inout 		          		HPS_ENET_MDIO,
	input 		          		HPS_ENET_RX_CLK,
	input 		     [3:0]		HPS_ENET_RX_DATA,
	input 		          		HPS_ENET_RX_DV,
	output		     [3:0]		HPS_ENET_TX_DATA,
	output		          		HPS_ENET_TX_EN,
	inout 		          		HPS_GSENSOR_INT,
	inout 		          		HPS_I2C0_SCLK,
	inout 		          		HPS_I2C0_SDAT,
	inout 		          		HPS_I2C1_SCLK,
	inout 		          		HPS_I2C1_SDAT,
	inout 		          		HPS_KEY,
	inout 		          		HPS_LED,
	inout 		          		HPS_LTC_GPIO,
	output		          		HPS_SD_CLK,
	inout 		          		HPS_SD_CMD,
	inout 		     [3:0]		HPS_SD_DATA,
	output		          		HPS_SPIM_CLK,
	input 		          		HPS_SPIM_MISO,
	output		          		HPS_SPIM_MOSI,
	inout 		          		HPS_SPIM_SS,
	input 		          		HPS_UART_RX,
	output		          		HPS_UART_TX,
	input 		          		HPS_USB_CLKOUT,
	inout 		     [7:0]		HPS_USB_DATA,
	input 		          		HPS_USB_DIR,
	input 		          		HPS_USB_NXT,
	output		          		HPS_USB_STP,
`endif
	
	//////////// KEY ////////////
	/* 3.3-V LVTTL */
	input				[1:0]			KEY,
	
	//////////// LED ////////////
	/* 3.3-V LVTTL */
	output			[7:0]			LED,
	
	//////////// SW ////////////
	/* 3.3-V LVTTL */
	input				[3:0]			SW

);

wire tx_pin;
wire rx_pin;

assign GPIO_0[5] = tx_pin;
assign GPIO_0[9] = tx_pin;
assign rx_pin = GPIO_0[7];

reg [7:0] tx_buffer;
wire [7:0] rx_buffer;

reg tx_start;
wire tx_done;
wire tx_busy;
wire rx_recv_sig;

localparam s_TX_INIT = 4'b1000;
localparam s_TX_IDLE  = 4'b0000;
localparam s_TX_READ  = 4'b0001;
localparam s_TX_START = 4'b0010;
localparam s_TX_STARTING = 4'b0011;
localparam s_TX_BUSY  = 4'b0100;
reg [3:0] TX_STATE = s_TX_INIT;

localparam s_RX_IDLE = 4'b0000;
localparam s_RX_SEND = 4'b0001;
reg [3:0] RX_STATE = s_RX_IDLE;

reg [7:0] tx_init_timeout = 4'b0;
reg [7:0] r_LED = 8'd0;
assign LED = r_LED;

localparam FIFO_EMPTY = 1'b1;

reg [7:0] tx_count = 8'd0;

always @(posedge CLOCK_50)
begin
	// Check if rx_recv_sig is high. If so, send byte to FIFO
	// THIS IGNORES BUFFER OVERFLOW.
	//r_LED[0] <= arm2esp_fifo_status[1];
	
	//r_LED[7:4] <= TX_STATE;
	r_LED <= tx_count;
	
	if(RX_STATE == s_RX_IDLE && rx_recv_sig)
	begin
		esp2arm_data <= {24'd0, rx_buffer};
		esp2arm_write <= 1'b1;
		RX_STATE <= s_RX_SEND;
		//rx_led_trig <= 1'b1;
	end
	else if(RX_STATE == s_RX_SEND)
	begin
		esp2arm_write <= 1'b0;
		//rx_led_trig <= 1'b0;
		if(!rx_recv_sig)
			RX_STATE <= s_RX_IDLE;
	end
	
	
	// Check if byte waiting in FIFO. If so, send byte to ESP32
	if(TX_STATE == s_TX_INIT)
	begin
		tx_init_timeout <= tx_init_timeout + 1'b1;
		if(tx_init_timeout >= 8'd200)
			TX_STATE <= s_TX_IDLE;
	end
	else if(TX_STATE == s_TX_IDLE)
	begin
		//r_LED[1] <= 1'b0;
		if(arm2esp_fifo_status[1] != FIFO_EMPTY && tx_busy != 1'b1 && tx_done != 1'b1) // If TX FIFO not empty
		begin
			tx_count <= tx_count + 1'b1;
			arm2esp_read <= 1'b1;
			//tx_led_trig <= 1'b1;
			TX_STATE <= s_TX_READ;
		end
	end
	
	else if(TX_STATE == s_TX_READ)
	begin
		//tx_led_trig <= 1'b0;
		TX_STATE <= s_TX_START;
	end	
	
	else if(TX_STATE == s_TX_START)
	begin
		arm2esp_read <= 1'b0;
		tx_buffer <= arm2esp_data[7:0];
		//r_LED <= r_LED + 1;
		tx_start <= 1'b1;
		if(tx_busy == 1'b1)
		begin
			tx_start <= 1'b0;
			TX_STATE <= s_TX_BUSY;
		end
	end
	
	else if(TX_STATE == s_TX_BUSY)
	begin
		//r_LED[1] <= 1'b1;
		if(tx_done == 1'b1)
		begin
			TX_STATE <= s_TX_IDLE;
		end
	end
	
end



uart_tx uart_out
(
	.i_Clock(CLOCK_UART) ,		// input  i_Clock_sig
	.i_Tx_DV(tx_start) ,		// input  i_Tx_DV_sig
	.i_Tx_Byte(tx_buffer) ,	// input [7:0] i_Tx_Byte_sig
	.o_Tx_Active(tx_busy) ,	// output  o_Tx_Active_sig
	.o_Tx_Serial(tx_pin) ,	// output  o_Tx_Serial_sig
	.o_Tx_Done(tx_done) 		// output  o_Tx_Done_sig
);

defparam uart_out.CLKS_PER_BIT = 87;

uart_rx uart_in
(
	.i_Clock(CLOCK_UART) ,		// input  i_Clock_sig
	.i_Rx_Serial(rx_pin) ,	// input  i_Rx_Serial_sig
	.o_Rx_DV(rx_recv_sig) ,	// output  o_Rx_DV_sig
	.o_Rx_Byte(rx_buffer) 	// output [7:0] o_Rx_Byte_sig
);

defparam uart_in.CLKS_PER_BIT = 87;

wire CLOCK_UART; // 10 MHz

wire [31:0] arm2esp_fifo_status;
wire [31:0] arm2esp_data;
reg arm2esp_read;

wire [31:0] esp2arm_fifo_status;
reg [31:0] esp2arm_data;
reg esp2arm_write;

FIFO_SYS u0 (
	.clk_clk                            (CLOCK_50),                            //                      clk.clk
	.reset_reset_n                      (1'b1),                      //                    reset.reset_n
	.uart_clock_outclk_clk              (CLOCK_UART),               //        uart_clock_outclk.clk
	
	//HPS ddr3
	.memory_mem_a                          ( HPS_DDR3_ADDR),                       //                memory.mem_a
	.memory_mem_ba                         ( HPS_DDR3_BA),                         //                .mem_ba
	.memory_mem_ck                         ( HPS_DDR3_CK_P),                       //                .mem_ck
	.memory_mem_ck_n                       ( HPS_DDR3_CK_N),                       //                .mem_ck_n
	.memory_mem_cke                        ( HPS_DDR3_CKE),                        //                .mem_cke
	.memory_mem_cs_n                       ( HPS_DDR3_CS_N),                       //                .mem_cs_n
	.memory_mem_ras_n                      ( HPS_DDR3_RAS_N),                      //                .mem_ras_n
	.memory_mem_cas_n                      ( HPS_DDR3_CAS_N),                      //                .mem_cas_n
	.memory_mem_we_n                       ( HPS_DDR3_WE_N),                       //                .mem_we_n
	.memory_mem_reset_n                    ( HPS_DDR3_RESET_N),                    //                .mem_reset_n
	.memory_mem_dq                         ( HPS_DDR3_DQ),                         //                .mem_dq
	.memory_mem_dqs                        ( HPS_DDR3_DQS_P),                      //                .mem_dqs
	.memory_mem_dqs_n                      ( HPS_DDR3_DQS_N),                      //                .mem_dqs_n
	.memory_mem_odt                        ( HPS_DDR3_ODT),                        //                .mem_odt
	.memory_mem_dm                         ( HPS_DDR3_DM),                         //                .mem_dm
	.memory_oct_rzqin                      ( HPS_DDR3_RZQ),                        //                .oct_rzqin                                  

	.hps_io_hps_io_uart0_inst_RX        (HPS_UART_RX),        //                   hps_io.hps_io_uart0_inst_RX
	.hps_io_hps_io_uart0_inst_TX        (HPS_UART_TX),         //                         .hps_io_uart0_inst_TX

	
	// Serial bytes from ARM to ESP32 - from FIFO
	.arm_2_esp32_fifo_out_csr_address   (32'b1),   					// arm_2_esp32_fifo_out_csr.address
	.arm_2_esp32_fifo_out_csr_read      (1'b1),      				//                         .read
	.arm_2_esp32_fifo_out_csr_writedata (1'b0), 						//                         .writedata
	.arm_2_esp32_fifo_out_csr_write     (1'b0),     				//                         .write
	.arm_2_esp32_fifo_out_csr_readdata  (arm2esp_fifo_status),  //                         .readdata
	.arm_2_esp32_fifo_out_readdata      (arm2esp_data),      	//     arm_2_esp32_fifo_out.readdata
	.arm_2_esp32_fifo_out_read          (arm2esp_read),         //                         .read
	
	// Serial bytes from ESP32 to ARM - onto FIFO
	.esp32_2_arm_fifo_in_writedata      (esp2arm_data),      	//      esp32_2_arm_fifo_in.writedata
	.esp32_2_arm_fifo_in_write          (esp2arm_write),        //                         .write
	.esp32_2_arm_fifo_in_csr_address    (32'b1),    				//  esp32_2_arm_fifo_in_csr.address
	.esp32_2_arm_fifo_in_csr_read       (1'b1),       				//                         .read
	.esp32_2_arm_fifo_in_csr_writedata  (1'b0),  					//                         .writedata
	.esp32_2_arm_fifo_in_csr_write      (1'b0),      				//                         .write
	.esp32_2_arm_fifo_in_csr_readdata   (esp2arm_fifo_status)   //                         .readdata
);

endmodule
