-- lfsr4: 4-bitni LFSR, polinom x^4 + x^3 + 1, perioda 15, reset na 0001

library ieee;
use ieee.std_logic_1164.all;

entity lfsr4 is
  port (
    clk, rst : in  std_logic;
    q        : out std_logic_vector(3 downto 0)
  );
end lfsr4;

architecture ponasanje of lfsr4 is
  signal r : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0001";
    elsif clk'event and clk = '1' then
      r(3 downto 1) <= r(2 downto 0);
      r(0) <= r(3) xor r(2);
    end if;
  end process;

  q <= r;

end ponasanje;
