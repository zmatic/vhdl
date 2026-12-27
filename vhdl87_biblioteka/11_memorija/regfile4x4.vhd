-- regfile4x4: Registarski fajl 4x4: sinhroni upis, kombinaciono citanje

library ieee;
use ieee.std_logic_1164.all;

entity regfile4x4 is
  port (
    clk, rst, we : in  std_logic;
    wa, ra       : in  std_logic_vector(1 downto 0);
    din          : in  std_logic_vector(3 downto 0);
    dout         : out std_logic_vector(3 downto 0)
  );
end regfile4x4;

architecture ponasanje of regfile4x4 is
  signal r0, r1, r2, r3 : std_logic_vector(3 downto 0);
begin

  process (clk, rst)
  begin
    if rst = '1' then
      r0 <= "0000";
      r1 <= "0000";
      r2 <= "0000";
      r3 <= "0000";
    elsif clk'event and clk = '1' then
      if we = '1' then
        case wa is
          when "00"   => r0 <= din;
          when "01"   => r1 <= din;
          when "10"   => r2 <= din;
          when others => r3 <= din;
        end case;
      end if;
    end if;
  end process;

  with ra select
    dout <= r0 when "00",
            r1 when "01",
            r2 when "10",
            r3 when others;

end ponasanje;
