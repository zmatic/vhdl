-- tff: T flip-flop sa asinhronim resetom: t=1 menja stanje, t=0 pamti

library ieee;
use ieee.std_logic_1164.all;

entity tff is
  port (
    clk, rst, t : in  std_logic;
    q           : out std_logic
  );
end tff;

architecture ponasanje of tff is
  signal qi : std_logic;
begin

  process (clk, rst)
  begin
    if rst = '1' then
      qi <= '0';
    elsif clk'event and clk = '1' then
      if t = '1' then
        qi <= not qi;
      end if;
    end if;
  end process;

  q <= qi;

end ponasanje;
