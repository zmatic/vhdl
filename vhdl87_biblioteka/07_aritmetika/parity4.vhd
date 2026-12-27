-- parity4: Generator parnosti za 4 bita: p=1 kada je broj jedinica neparan

library ieee;
use ieee.std_logic_1164.all;

entity parity4 is
  port (
    d : in  std_logic_vector(3 downto 0);
    p : out std_logic
  );
end parity4;

architecture ponasanje of parity4 is
begin

  p <= d(0) xor d(1) xor d(2) xor d(3);

end ponasanje;
