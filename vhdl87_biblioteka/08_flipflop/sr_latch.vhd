-- sr_latch: SR lec: s postavlja, r resetuje (r ima prednost)

library ieee;
use ieee.std_logic_1164.all;

entity sr_latch is
  port (
    s, r : in  std_logic;
    q    : out std_logic
  );
end sr_latch;

architecture ponasanje of sr_latch is
begin

  process (s, r)
  begin
    if r = '1' then
      q <= '0';
    elsif s = '1' then
      q <= '1';
    end if;
  end process;

end ponasanje;
