-- cnt4_gray: 4-bitni brojac u Grejovom kodu

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt4_gray is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0)
  );
end cnt4_gray;

architecture ponasanje of cnt4_gray is
  signal cnt : unsigned(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "0000";
    elsif clk'event and clk = '1' then
      if en = '1' then
        cnt <= cnt + 1;
      end if;
    end if;
  end process;

  q(3) <= cnt(3);
  q(2) <= cnt(3) xor cnt(2);
  q(1) <= cnt(2) xor cnt(1);
  q(0) <= cnt(1) xor cnt(0);

end ponasanje;
