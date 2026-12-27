-- clk_div: Delitelj takta sa 2, 4, 8 i 16

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clk_div is
  port (
    clk, rst                : in  std_logic;
    div2, div4, div8, div16 : out std_logic
  );
end clk_div;

architecture ponasanje of clk_div is
  signal cnt : unsigned(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "0000";
    elsif clk'event and clk = '1' then
      cnt <= cnt + 1;
    end if;
  end process;

  div2  <= cnt(0);
  div4  <= cnt(1);
  div8  <= cnt(2);
  div16 <= cnt(3);

end ponasanje;
