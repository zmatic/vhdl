-- cnt_mod10: Dekadni (BCD) brojac (0 do 9), cout=1 kada je q=9 i en=1

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cnt_mod10 is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0);
    cout         : out std_logic
  );
end cnt_mod10;

architecture ponasanje of cnt_mod10 is
  signal cnt : unsigned(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      cnt <= "0000";
    elsif clk'event and clk = '1' then
      if en = '1' then
        if cnt = 9 then
          cnt <= "0000";
        else
          cnt <= cnt + 1;
        end if;
      end if;
    end if;
  end process;

  q    <= std_logic_vector(cnt);
  cout <= '1' when cnt = 9 and en = '1' else '0';

end ponasanje;
