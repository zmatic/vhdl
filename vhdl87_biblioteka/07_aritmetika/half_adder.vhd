-- half_adder: Polusabirac

library ieee;
use ieee.std_logic_1164.all;

entity half_adder is
  port (
    a, b    : in  std_logic;
    s, cout : out std_logic
  );
end half_adder;

architecture ponasanje of half_adder is
begin

  s    <= a xor b;
  cout <= a and b;

end ponasanje;
