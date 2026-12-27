-- cnt4_ring: 4-bitni kruzni (ring) brojac: 0001, 0010, 0100, 1000

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_ring is
  port (
    clk, rst : in  std_logic;
    q        : out std_logic_vector(3 downto 0)
  );
end cnt4_ring;

architecture ponasanje of cnt4_ring is
  signal r : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0001";
    elsif clk'event and clk = '1' then
      r(3 downto 1) <= r(2 downto 0);
      r(0) <= r(3);
    end if;
  end process;

  q <= r;

end ponasanje;
