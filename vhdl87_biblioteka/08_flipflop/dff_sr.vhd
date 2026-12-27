-- dff_sr: D flip-flop sa sinhronim resetom

library ieee;
use ieee.std_logic_1164.all;

entity dff_sr is
  port (
    clk, rst, d : in  std_logic;
    q           : out std_logic
  );
end dff_sr;

architecture ponasanje of dff_sr is
begin

  process (clk)
  begin
    if clk'event and clk = '1' then
      if rst = '1' then
        q <= '0';
      else
        q <= d;
      end if;
    end if;
  end process;

end ponasanje;
