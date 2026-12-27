-- dff_as: D flip-flop sa asinhronim setom

library ieee;
use ieee.std_logic_1164.all;

entity dff_as is
  port (
    clk, set, d : in  std_logic;
    q           : out std_logic
  );
end dff_as;

architecture ponasanje of dff_as is
begin

  process (clk, set)
  begin
    if set = '1' then
      q <= '1';
    elsif clk'event and clk = '1' then
      q <= d;
    end if;
  end process;

end ponasanje;
