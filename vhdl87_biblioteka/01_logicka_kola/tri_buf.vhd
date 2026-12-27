-- tri_buf: Trostaticki bafer: en=1 propusta ulaz, en=0 izlaz je u stanju visoke impedanse

library ieee;
use ieee.std_logic_1164.all;

entity tri_buf is
  port (
    a, en : in  std_logic;
    y     : out std_logic
  );
end tri_buf;

architecture ponasanje of tri_buf is
begin

  y <= a when en = '1' else 'Z';

end ponasanje;
