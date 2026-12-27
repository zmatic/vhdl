-- full_subtractor_str: Potpuni oduzimac preko dva poluoduzimaca

library ieee;
use ieee.std_logic_1164.all;

entity full_subtractor_str is
  port (
    a, b, bin : in  std_logic;
    d, bout   : out std_logic
  );
end full_subtractor_str;

architecture struktura of full_subtractor_str is
  component half_subtractor
    port (
      a, b    : in  std_logic;
      d, bout : out std_logic
    );
  end component;

  signal d1, b1, b2 : std_logic;
begin

  u0: half_subtractor port map (a => a,  b => b,   d => d1, bout => b1);
  u1: half_subtractor port map (a => d1, b => bin, d => d,  bout => b2);

  bout <= b1 or b2;

end struktura;
