-- edge_det: Detektor rastuce ivice: y traje jedan takt posle promene ulaza sa 0 na 1

library ieee;
use ieee.std_logic_1164.all;

entity edge_det is
  port (
    clk, rst, x : in  std_logic;
    y           : out std_logic
  );
end edge_det;

architecture ponasanje of edge_det is
  signal x1, x2 : std_logic;
begin

  process (clk, rst)
  begin
    if rst = '1' then
      x1 <= '0';
      x2 <= '0';
    elsif clk'event and clk = '1' then
      x1 <= x;
      x2 <= x1;
    end if;
  end process;

  y <= x1 and not x2;

end ponasanje;
