-- piso4: 4-bitni pomeracki registar, paralelni ulaz i serijski izlaz (PISO), prvo izlazi d(3)

library ieee;
use ieee.std_logic_1164.all;

entity piso4 is
  port (
    clk, rst, load : in  std_logic;
    d              : in  std_logic_vector(3 downto 0);
    so             : out std_logic
  );
end piso4;

architecture ponasanje of piso4 is
  signal r : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0000";
    elsif clk'event and clk = '1' then
      if load = '1' then
        r <= d;
      else
        r(3 downto 1) <= r(2 downto 0);
        r(0) <= '0';
      end if;
    end if;
  end process;

  so <= r(3);

end ponasanje;
