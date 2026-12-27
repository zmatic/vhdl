-- parity8: Generator parnosti za 8 bita: p=1 kada je broj jedinica neparan

library ieee;
use ieee.std_logic_1164.all;

entity parity8 is
  port (
    d : in  std_logic_vector(7 downto 0);
    p : out std_logic
  );
end parity8;

architecture ponasanje of parity8 is
begin

  p <= d(0) xor d(1) xor d(2) xor d(3) xor d(4) xor d(5) xor d(6) xor d(7);

end ponasanje;
