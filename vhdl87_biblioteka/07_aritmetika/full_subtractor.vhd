-- full_subtractor: Potpuni oduzimac: d = a - b - bin, bout je pozajmica

library ieee;
use ieee.std_logic_1164.all;

entity full_subtractor is
  port (
    a, b, bin : in  std_logic;
    d, bout   : out std_logic
  );
end full_subtractor;

architecture ponasanje of full_subtractor is
begin

  d    <= a xor b xor bin;
  bout <= (b and not a) or (bin and not a) or (b and bin);

end ponasanje;
