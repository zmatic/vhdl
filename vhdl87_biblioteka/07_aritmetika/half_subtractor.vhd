-- half_subtractor: Poluoduzimac: d = a - b, bout je pozajmica

library ieee;
use ieee.std_logic_1164.all;

entity half_subtractor is
  port (
    a, b    : in  std_logic;
    d, bout : out std_logic
  );
end half_subtractor;

architecture ponasanje of half_subtractor is
begin

  d    <= a xor b;
  bout <= b and not a;

end ponasanje;
