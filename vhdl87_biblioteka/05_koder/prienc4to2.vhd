-- prienc4to2: Prioritetni koder 4 na 2, najveci prioritet ima d(3), valid=1 kada postoji bar jedna jedinica

library ieee;
use ieee.std_logic_1164.all;

entity prienc4to2 is
  port (
    d     : in  std_logic_vector(3 downto 0);
    y     : out std_logic_vector(1 downto 0);
    valid : out std_logic
  );
end prienc4to2;

architecture ponasanje of prienc4to2 is
begin

  y <= "11" when d(3) = '1' else
       "10" when d(2) = '1' else
       "01" when d(1) = '1' else
       "00";

  valid <= d(0) or d(1) or d(2) or d(3);

end ponasanje;
