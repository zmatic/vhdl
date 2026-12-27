-- dec4to16_str: Dekoder 4 na 16 preko pet dec2to4

library ieee;
use ieee.std_logic_1164.all;

entity dec4to16_str is
  port (
    a  : in  std_logic_vector(3 downto 0);
    en : in  std_logic;
    y  : out std_logic_vector(15 downto 0)
  );
end dec4to16_str;

architecture struktura of dec4to16_str is
  component dec2to4
    port (
      a  : in  std_logic_vector(1 downto 0);
      en : in  std_logic;
      y  : out std_logic_vector(3 downto 0)
    );
  end component;

  signal t : std_logic_vector(3 downto 0);
begin

  -- gornja dva bita biraju koji dekoder radi
  u0: dec2to4 port map (a => a(3 downto 2), en => en,   y => t);
  u1: dec2to4 port map (a => a(1 downto 0), en => t(0), y => y(3 downto 0));
  u2: dec2to4 port map (a => a(1 downto 0), en => t(1), y => y(7 downto 4));
  u3: dec2to4 port map (a => a(1 downto 0), en => t(2), y => y(11 downto 8));
  u4: dec2to4 port map (a => a(1 downto 0), en => t(3), y => y(15 downto 12));

end struktura;
