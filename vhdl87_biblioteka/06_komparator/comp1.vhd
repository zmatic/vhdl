-- comp1: Jednobitni komparator

library ieee;
use ieee.std_logic_1164.all;

entity comp1 is
  port (
    a, b       : in  std_logic;
    gt, eq, lt : out std_logic
  );
end comp1;

architecture ponasanje of comp1 is
begin

  gt <= a and not b;
  eq <= not (a xor b);
  lt <= b and not a;

end ponasanje;
