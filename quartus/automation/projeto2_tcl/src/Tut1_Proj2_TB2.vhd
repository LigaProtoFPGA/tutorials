-- Sweep all 256 input pairs: aa changes every 10 ns and bb every 160 ns.
-- Created by Ney Calazans
-- Last modified in 23/08/2025
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity soma4b_tb2 is
end soma4b_tb2;

architecture soma4b_tb2 of soma4b_tb2 is
  -- Initial values for simulation only.
  signal aa	  : std_logic_vector(3 downto 0):="0000";
  signal bb	  : std_logic_vector(3 downto 0):="0000";
  signal soma : std_logic_vector(3 downto 0):="0000";
begin

  UTT : entity work.soma4b
        port map ( A => aa, B => bb,
                   Sum => soma);

	process (aa)
		begin
			if (aa/=x"F") then
				aa <= aa+x"1" after 10 ns;
			else aa <= x"0" after 10 ns;
		end if;
	end process;

	process (bb)
		begin
			if (bb/=x"F") then
				bb <= bb+x"1" after 160 ns;
			else bb <= x"0" after 160 ns;
		end if;
	end process;

end soma4b_tb2;
