-- rol4: 4-bitni kruzni pomerac ulevo za s mesta (barrel shifter)

library ieee;
use ieee.std_logic_1164.all;

entity rol4 is
  port (
    d : in  std_logic_vector(3 downto 0);
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end rol4;

architecture ponasanje of rol4 is
begin

  with s select
    y <= d                         when "00",
         d(2) & d(1) & d(0) & d(3) when "01",
         d(1) & d(0) & d(3) & d(2) when "10",
         d(0) & d(3) & d(2) & d(1) when others;

end ponasanje;
