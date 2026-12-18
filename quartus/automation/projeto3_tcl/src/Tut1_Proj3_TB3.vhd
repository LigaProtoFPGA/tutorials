-- Adapted from TB1 to test latch_arch with the same stimuli.
-- Based on the VHDL tutorials by Professor Ney Calazans.
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity flip_flop_d_es_tb3 is
end flip_flop_d_es_tb3;

architecture flip_flop_d_es_tb3 of flip_flop_d_es_tb3 is
  signal preset, clear : std_logic;
  signal clk : std_logic:= '0';
  signal ent  : std_logic:= '0';
  signal saida, saida_n: std_logic;

begin

  UUT : entity work.flip_flop_d_es(latch_arch)
        port map	( pre_n => preset, clr_n => clear,
                    d => ent, clk => clk,
						  q => saida, q_n => saida_n);

  -- Active-low asynchronous preset and clear.
  preset <= '1', '0' after 10 ns, '1' after 20 ns;
  clear  <= '1', '0' after 28 ns, '1' after 40 ns;

  clk	<= not clk after 5 ns;
  ent	<= '0', '1' after 24 ns, '0' after 60 ns;

end flip_flop_d_es_tb3;
