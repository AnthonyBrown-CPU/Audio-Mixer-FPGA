	component UART_CLK is
		port (
			clk_clk          : in  std_logic := 'X'; -- clk
			reset_reset_n    : in  std_logic := 'X'; -- reset_n
			pll_0_outclk_clk : out std_logic         -- clk
		);
	end component UART_CLK;

	u0 : component UART_CLK
		port map (
			clk_clk          => CONNECTED_TO_clk_clk,          --          clk.clk
			reset_reset_n    => CONNECTED_TO_reset_reset_n,    --        reset.reset_n
			pll_0_outclk_clk => CONNECTED_TO_pll_0_outclk_clk  -- pll_0_outclk.clk
		);

