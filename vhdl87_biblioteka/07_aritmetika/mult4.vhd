-- mult4: Mnozac 4x4 bita neoznacenih brojeva

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mult4 is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    p    : out std_logic_vector(7 downto 0)
  );
end mult4;

architecture ponasanje of mult4 is
begin

  p <= std_logic_vector(unsigned(a) * unsigned(b));

end ponasanje;
