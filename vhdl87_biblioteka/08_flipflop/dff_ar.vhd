-- dff_ar: D flip-flop sa asinhronim resetom

library ieee;
use ieee.std_logic_1164.all;

entity dff_ar is
  port (
    clk, rst, d : in  std_logic;
    q           : out std_logic
  );
end dff_ar;

architecture ponasanje of dff_ar is
begin

  process (clk, rst)
  begin
    if rst = '1' then
      q <= '0';
    elsif clk'event and clk = '1' then
      q <= d;
    end if;
  end process;

end ponasanje;
