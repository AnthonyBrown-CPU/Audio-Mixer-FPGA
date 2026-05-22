	component FIFO_SYS is
		port (
			arm_2_esp32_fifo_out_readdata      : out   std_logic_vector(31 downto 0);                    -- readdata
			arm_2_esp32_fifo_out_read          : in    std_logic                     := 'X';             -- read
			arm_2_esp32_fifo_out_csr_address   : in    std_logic_vector(2 downto 0)  := (others => 'X'); -- address
			arm_2_esp32_fifo_out_csr_read      : in    std_logic                     := 'X';             -- read
			arm_2_esp32_fifo_out_csr_writedata : in    std_logic_vector(31 downto 0) := (others => 'X'); -- writedata
			arm_2_esp32_fifo_out_csr_write     : in    std_logic                     := 'X';             -- write
			arm_2_esp32_fifo_out_csr_readdata  : out   std_logic_vector(31 downto 0);                    -- readdata
			clk_clk                            : in    std_logic                     := 'X';             -- clk
			esp32_2_arm_fifo_in_writedata      : in    std_logic_vector(31 downto 0) := (others => 'X'); -- writedata
			esp32_2_arm_fifo_in_write          : in    std_logic                     := 'X';             -- write
			esp32_2_arm_fifo_in_csr_address    : in    std_logic_vector(2 downto 0)  := (others => 'X'); -- address
			esp32_2_arm_fifo_in_csr_read       : in    std_logic                     := 'X';             -- read
			esp32_2_arm_fifo_in_csr_writedata  : in    std_logic_vector(31 downto 0) := (others => 'X'); -- writedata
			esp32_2_arm_fifo_in_csr_write      : in    std_logic                     := 'X';             -- write
			esp32_2_arm_fifo_in_csr_readdata   : out   std_logic_vector(31 downto 0);                    -- readdata
			hps_io_hps_io_uart0_inst_RX        : in    std_logic                     := 'X';             -- hps_io_uart0_inst_RX
			hps_io_hps_io_uart0_inst_TX        : out   std_logic;                                        -- hps_io_uart0_inst_TX
			memory_mem_a                       : out   std_logic_vector(14 downto 0);                    -- mem_a
			memory_mem_ba                      : out   std_logic_vector(2 downto 0);                     -- mem_ba
			memory_mem_ck                      : out   std_logic;                                        -- mem_ck
			memory_mem_ck_n                    : out   std_logic;                                        -- mem_ck_n
			memory_mem_cke                     : out   std_logic;                                        -- mem_cke
			memory_mem_cs_n                    : out   std_logic;                                        -- mem_cs_n
			memory_mem_ras_n                   : out   std_logic;                                        -- mem_ras_n
			memory_mem_cas_n                   : out   std_logic;                                        -- mem_cas_n
			memory_mem_we_n                    : out   std_logic;                                        -- mem_we_n
			memory_mem_reset_n                 : out   std_logic;                                        -- mem_reset_n
			memory_mem_dq                      : inout std_logic_vector(31 downto 0) := (others => 'X'); -- mem_dq
			memory_mem_dqs                     : inout std_logic_vector(3 downto 0)  := (others => 'X'); -- mem_dqs
			memory_mem_dqs_n                   : inout std_logic_vector(3 downto 0)  := (others => 'X'); -- mem_dqs_n
			memory_mem_odt                     : out   std_logic;                                        -- mem_odt
			memory_mem_dm                      : out   std_logic_vector(3 downto 0);                     -- mem_dm
			memory_oct_rzqin                   : in    std_logic                     := 'X';             -- oct_rzqin
			reset_reset_n                      : in    std_logic                     := 'X';             -- reset_n
			uart_clock_outclk_clk              : out   std_logic                                         -- clk
		);
	end component FIFO_SYS;

	u0 : component FIFO_SYS
		port map (
			arm_2_esp32_fifo_out_readdata      => CONNECTED_TO_arm_2_esp32_fifo_out_readdata,      --     arm_2_esp32_fifo_out.readdata
			arm_2_esp32_fifo_out_read          => CONNECTED_TO_arm_2_esp32_fifo_out_read,          --                         .read
			arm_2_esp32_fifo_out_csr_address   => CONNECTED_TO_arm_2_esp32_fifo_out_csr_address,   -- arm_2_esp32_fifo_out_csr.address
			arm_2_esp32_fifo_out_csr_read      => CONNECTED_TO_arm_2_esp32_fifo_out_csr_read,      --                         .read
			arm_2_esp32_fifo_out_csr_writedata => CONNECTED_TO_arm_2_esp32_fifo_out_csr_writedata, --                         .writedata
			arm_2_esp32_fifo_out_csr_write     => CONNECTED_TO_arm_2_esp32_fifo_out_csr_write,     --                         .write
			arm_2_esp32_fifo_out_csr_readdata  => CONNECTED_TO_arm_2_esp32_fifo_out_csr_readdata,  --                         .readdata
			clk_clk                            => CONNECTED_TO_clk_clk,                            --                      clk.clk
			esp32_2_arm_fifo_in_writedata      => CONNECTED_TO_esp32_2_arm_fifo_in_writedata,      --      esp32_2_arm_fifo_in.writedata
			esp32_2_arm_fifo_in_write          => CONNECTED_TO_esp32_2_arm_fifo_in_write,          --                         .write
			esp32_2_arm_fifo_in_csr_address    => CONNECTED_TO_esp32_2_arm_fifo_in_csr_address,    --  esp32_2_arm_fifo_in_csr.address
			esp32_2_arm_fifo_in_csr_read       => CONNECTED_TO_esp32_2_arm_fifo_in_csr_read,       --                         .read
			esp32_2_arm_fifo_in_csr_writedata  => CONNECTED_TO_esp32_2_arm_fifo_in_csr_writedata,  --                         .writedata
			esp32_2_arm_fifo_in_csr_write      => CONNECTED_TO_esp32_2_arm_fifo_in_csr_write,      --                         .write
			esp32_2_arm_fifo_in_csr_readdata   => CONNECTED_TO_esp32_2_arm_fifo_in_csr_readdata,   --                         .readdata
			hps_io_hps_io_uart0_inst_RX        => CONNECTED_TO_hps_io_hps_io_uart0_inst_RX,        --                   hps_io.hps_io_uart0_inst_RX
			hps_io_hps_io_uart0_inst_TX        => CONNECTED_TO_hps_io_hps_io_uart0_inst_TX,        --                         .hps_io_uart0_inst_TX
			memory_mem_a                       => CONNECTED_TO_memory_mem_a,                       --                   memory.mem_a
			memory_mem_ba                      => CONNECTED_TO_memory_mem_ba,                      --                         .mem_ba
			memory_mem_ck                      => CONNECTED_TO_memory_mem_ck,                      --                         .mem_ck
			memory_mem_ck_n                    => CONNECTED_TO_memory_mem_ck_n,                    --                         .mem_ck_n
			memory_mem_cke                     => CONNECTED_TO_memory_mem_cke,                     --                         .mem_cke
			memory_mem_cs_n                    => CONNECTED_TO_memory_mem_cs_n,                    --                         .mem_cs_n
			memory_mem_ras_n                   => CONNECTED_TO_memory_mem_ras_n,                   --                         .mem_ras_n
			memory_mem_cas_n                   => CONNECTED_TO_memory_mem_cas_n,                   --                         .mem_cas_n
			memory_mem_we_n                    => CONNECTED_TO_memory_mem_we_n,                    --                         .mem_we_n
			memory_mem_reset_n                 => CONNECTED_TO_memory_mem_reset_n,                 --                         .mem_reset_n
			memory_mem_dq                      => CONNECTED_TO_memory_mem_dq,                      --                         .mem_dq
			memory_mem_dqs                     => CONNECTED_TO_memory_mem_dqs,                     --                         .mem_dqs
			memory_mem_dqs_n                   => CONNECTED_TO_memory_mem_dqs_n,                   --                         .mem_dqs_n
			memory_mem_odt                     => CONNECTED_TO_memory_mem_odt,                     --                         .mem_odt
			memory_mem_dm                      => CONNECTED_TO_memory_mem_dm,                      --                         .mem_dm
			memory_oct_rzqin                   => CONNECTED_TO_memory_oct_rzqin,                   --                         .oct_rzqin
			reset_reset_n                      => CONNECTED_TO_reset_reset_n,                      --                    reset.reset_n
			uart_clock_outclk_clk              => CONNECTED_TO_uart_clock_outclk_clk               --        uart_clock_outclk.clk
		);

