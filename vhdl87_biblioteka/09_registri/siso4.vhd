-- siso4: 4-bitni pomeracki registar, serijski ulaz i serijski izlaz (SISO)

library ieee;
use ieee.std_logic_1164.all;

entity siso4 is
  port (
    clk, rst, si : in  std_logic;
    so           : out std_logic
  );
end siso4;

architecture ponasanje of siso4 is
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

  so <= r(3);

end ponasanje;
