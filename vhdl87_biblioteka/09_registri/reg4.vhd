-- reg4: 4-bitni registar sa paralelnim upisom (PIPO), en je dozvola upisa

library ieee;
use ieee.std_logic_1164.all;

entity reg4 is
  port (
    clk, rst, en : in  std_logic;
    d            : in  std_logic_vector(3 downto 0);
    q            : out std_logic_vector(3 downto 0)
  );
end reg4;

architecture ponasanje of reg4 is
begin

  process (clk, rst)
  begin
    if rst = '1' then
      q <= "0000";
    elsif clk'event and clk = '1' then
      if en = '1' then
        q <= d;
      end if;
    end if;
  end process;

end ponasanje;
