-- prienc8to3_str: Prioritetni koder 8 na 3 preko dva prienc4to2

library ieee;
use ieee.std_logic_1164.all;

entity prienc8to3_str is
  port (
    d     : in  std_logic_vector(7 downto 0);
    y     : out std_logic_vector(2 downto 0);
    valid : out std_logic
  );
end prienc8to3_str;

architecture struktura of prienc8to3_str is
  component prienc4to2
    port (
      d     : in  std_logic_vector(3 downto 0);
      y     : out std_logic_vector(1 downto 0);
      valid : out std_logic
    );
  end component;

  signal y_lo, y_hi : std_logic_vector(1 downto 0);
  signal v_lo, v_hi : std_logic;
begin

  u0: prienc4to2 port map (d => d(3 downto 0), y => y_lo, valid => v_lo);
  u1: prienc4to2 port map (d => d(7 downto 4), y => y_hi, valid => v_hi);

  -- gornja polovina ima prednost
  y(2) <= v_hi;
  y(1 downto 0) <= y_hi when v_hi = '1' else y_lo;
  valid <= v_hi or v_lo;

end struktura;
