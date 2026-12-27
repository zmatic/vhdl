-- enc8to3_str: Koder 8 na 3 preko dva enc4to2

library ieee;
use ieee.std_logic_1164.all;

entity enc8to3_str is
  port (
    d : in  std_logic_vector(7 downto 0);
    y : out std_logic_vector(2 downto 0)
  );
end enc8to3_str;

architecture struktura of enc8to3_str is
  component enc4to2
    port (
      d : in  std_logic_vector(3 downto 0);
      y : out std_logic_vector(1 downto 0)
    );
  end component;

  signal lo, hi : std_logic_vector(1 downto 0);
begin

  u0: enc4to2 port map (d => d(3 downto 0), y => lo);
  u1: enc4to2 port map (d => d(7 downto 4), y => hi);

  y(1 downto 0) <= lo or hi;
  y(2) <= d(4) or d(5) or d(6) or d(7);

end struktura;
