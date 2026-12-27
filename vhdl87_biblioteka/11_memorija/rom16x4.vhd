-- rom16x4: ROM 16x4, kombinaciono citanje (sadrzaj: kvadrat adrese po modulu 16)

library ieee;
use ieee.std_logic_1164.all;

entity rom16x4 is
  port (
    addr : in  std_logic_vector(3 downto 0);
    dout : out std_logic_vector(3 downto 0)
  );
end rom16x4;

architecture ponasanje of rom16x4 is
begin

  with addr select
    dout <= "0000" when "0000",
            "0001" when "0001",
            "0100" when "0010",
            "1001" when "0011",
            "0000" when "0100",
            "1001" when "0101",
            "0100" when "0110",
            "0001" when "0111",
            "0000" when "1000",
            "0001" when "1001",
            "0100" when "1010",
            "1001" when "1011",
            "0000" when "1100",
            "1001" when "1101",
            "0100" when "1110",
            "0001" when others;

end ponasanje;
