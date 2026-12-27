-- sipo4: 4-bitni pomeracki registar, serijski ulaz i paralelni izlaz (SIPO)

library ieee;
use ieee.std_logic_1164.all;

entity sipo4 is
  port (
    clk, rst, si : in  std_logic;
    q            : out std_logic_vector(3 downto 0)
  );
end sipo4;

architecture ponasanje of sipo4 is
  signal r : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0000";
    elsif clk'event and clk = '1' then
      r(3 downto 1) <= r(2 downto 0);
      r(0) <= si;
    end if;
  end process;

  q <= r;

end ponasanje;
