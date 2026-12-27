-- cnt4_johnson: 4-bitni Dzonsonov brojac, 8 stanja

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_johnson is
  port (
    clk, rst : in  std_logic;
    q        : out std_logic_vector(3 downto 0)
  );
end cnt4_johnson;

architecture ponasanje of cnt4_johnson is
  signal r : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0000";
    elsif clk'event and clk = '1' then
      r(3 downto 1) <= r(2 downto 0);
      r(0) <= not r(3);
    end if;
  end process;

  q <= r;

end ponasanje;
