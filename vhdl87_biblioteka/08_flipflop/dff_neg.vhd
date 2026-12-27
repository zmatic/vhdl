-- dff_neg: D flip-flop na opadajucu ivicu

library ieee;
use ieee.std_logic_1164.all;

entity dff_neg is
  port (
    clk, d : in  std_logic;
    q      : out std_logic
  );
end dff_neg;

architecture ponasanje of dff_neg is
begin

  process (clk)
  begin
    if clk'event and clk = '0' then
      q <= d;
    end if;
  end process;

end ponasanje;
