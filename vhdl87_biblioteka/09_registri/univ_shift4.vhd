-- univ_shift4: Univerzalni pomeracki registar: 00 pamti, 01 pomera udesno, 10 pomera ulevo, 11 paralelni upis

library ieee;
use ieee.std_logic_1164.all;

entity univ_shift4 is
  port (
    clk, rst : in  std_logic;
    mode     : in  std_logic_vector(1 downto 0);
    sr, sl   : in  std_logic;
    d        : in  std_logic_vector(3 downto 0);
    q        : out std_logic_vector(3 downto 0)
  );
end univ_shift4;

architecture ponasanje of univ_shift4 is
  signal r : std_logic_vector(3 downto 0);
begin

  -- sr je serijski ulaz pri pomeranju udesno, sl pri pomeranju ulevo
  process (clk, rst)
  begin
    if rst = '1' then
      r <= "0000";
    elsif clk'event and clk = '1' then
      case mode is
        when "01"   => r <= sr & r(3 downto 1);
        when "10"   => r <= r(2) & r(1) & r(0) & sl;
        when "11"   => r <= d;
        when others => r <= r;
      end case;
    end if;
  end process;

  q <= r;

end ponasanje;
