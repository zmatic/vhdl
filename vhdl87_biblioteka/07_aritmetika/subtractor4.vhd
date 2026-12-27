-- subtractor4: 4-bitni oduzimac: d = a - b - bin, bout=1 kada je rezultat negativan

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity subtractor4 is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    bin  : in  std_logic;
    d    : out std_logic_vector(3 downto 0);
    bout : out std_logic
  );
end subtractor4;

architecture ponasanje of subtractor4 is
  signal dif : unsigned(4 downto 0);   -- najvisi bit je pozajmica
begin

  process (a, b, bin)
  begin
    if bin = '1' then
      dif <= ('0' & unsigned(a)) - ('0' & unsigned(b)) - 1;
    else
      dif <= ('0' & unsigned(a)) - ('0' & unsigned(b));
    end if;
  end process;

  d    <= std_logic_vector(dif(3 downto 0));
  bout <= dif(4);

end ponasanje;
