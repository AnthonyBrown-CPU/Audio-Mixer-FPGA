	FIFO_SYS u0 (
		.arm_2_esp32_fifo_out_readdata      (<connected-to-arm_2_esp32_fifo_out_readdata>),      //     arm_2_esp32_fifo_out.readdata
		.arm_2_esp32_fifo_out_read          (<connected-to-arm_2_esp32_fifo_out_read>),          //                         .read
		.arm_2_esp32_fifo_out_csr_address   (<connected-to-arm_2_esp32_fifo_out_csr_address>),   // arm_2_esp32_fifo_out_csr.address
		.arm_2_esp32_fifo_out_csr_read      (<connected-to-arm_2_esp32_fifo_out_csr_read>),      //                         .read
		.arm_2_esp32_fifo_out_csr_writedata (<connected-to-arm_2_esp32_fifo_out_csr_writedata>), //                         .writedata
		.arm_2_esp32_fifo_out_csr_write     (<connected-to-arm_2_esp32_fifo_out_csr_write>),     //                         .write
		.arm_2_esp32_fifo_out_csr_readdata  (<connected-to-arm_2_esp32_fifo_out_csr_readdata>),  //                         .readdata
		.clk_clk                            (<connected-to-clk_clk>),                            //                      clk.clk
		.esp32_2_arm_fifo_in_writedata      (<connected-to-esp32_2_arm_fifo_in_writedata>),      //      esp32_2_arm_fifo_in.writedata
		.esp32_2_arm_fifo_in_write          (<connected-to-esp32_2_arm_fifo_in_write>),          //                         .write
		.esp32_2_arm_fifo_in_csr_address    (<connected-to-esp32_2_arm_fifo_in_csr_address>),    //  esp32_2_arm_fifo_in_csr.address
		.esp32_2_arm_fifo_in_csr_read       (<connected-to-esp32_2_arm_fifo_in_csr_read>),       //                         .read
		.esp32_2_arm_fifo_in_csr_writedata  (<connected-to-esp32_2_arm_fifo_in_csr_writedata>),  //                         .writedata
		.esp32_2_arm_fifo_in_csr_write      (<connected-to-esp32_2_arm_fifo_in_csr_write>),      //                         .write
		.esp32_2_arm_fifo_in_csr_readdata   (<connected-to-esp32_2_arm_fifo_in_csr_readdata>),   //                         .readdata
		.hps_io_hps_io_uart0_inst_RX        (<connected-to-hps_io_hps_io_uart0_inst_RX>),        //                   hps_io.hps_io_uart0_inst_RX
		.hps_io_hps_io_uart0_inst_TX        (<connected-to-hps_io_hps_io_uart0_inst_TX>),        //                         .hps_io_uart0_inst_TX
		.memory_mem_a                       (<connected-to-memory_mem_a>),                       //                   memory.mem_a
		.memory_mem_ba                      (<connected-to-memory_mem_ba>),                      //                         .mem_ba
		.memory_mem_ck                      (<connected-to-memory_mem_ck>),                      //                         .mem_ck
		.memory_mem_ck_n                    (<connected-to-memory_mem_ck_n>),                    //                         .mem_ck_n
		.memory_mem_cke                     (<connected-to-memory_mem_cke>),                     //                         .mem_cke
		.memory_mem_cs_n                    (<connected-to-memory_mem_cs_n>),                    //                         .mem_cs_n
		.memory_mem_ras_n                   (<connected-to-memory_mem_ras_n>),                   //                         .mem_ras_n
		.memory_mem_cas_n                   (<connected-to-memory_mem_cas_n>),                   //                         .mem_cas_n
		.memory_mem_we_n                    (<connected-to-memory_mem_we_n>),                    //                         .mem_we_n
		.memory_mem_reset_n                 (<connected-to-memory_mem_reset_n>),                 //                         .mem_reset_n
		.memory_mem_dq                      (<connected-to-memory_mem_dq>),                      //                         .mem_dq
		.memory_mem_dqs                     (<connected-to-memory_mem_dqs>),                     //                         .mem_dqs
		.memory_mem_dqs_n                   (<connected-to-memory_mem_dqs_n>),                   //                         .mem_dqs_n
		.memory_mem_odt                     (<connected-to-memory_mem_odt>),                     //                         .mem_odt
		.memory_mem_dm                      (<connected-to-memory_mem_dm>),                      //                         .mem_dm
		.memory_oct_rzqin                   (<connected-to-memory_oct_rzqin>),                   //                         .oct_rzqin
		.reset_reset_n                      (<connected-to-reset_reset_n>),                      //                    reset.reset_n
		.uart_clock_outclk_clk              (<connected-to-uart_clock_outclk_clk>)               //        uart_clock_outclk.clk
	);

