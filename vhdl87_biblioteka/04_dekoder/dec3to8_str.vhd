-- dec3to8_str: Dekoder 3 na 8 preko dva dec2to4

library ieee;
use ieee.std_logic_1164.all;

entity dec3to8_str is
  port (
    a  : in  std_logic_vector(2 downto 0);
    en : in  std_logic;
    y  : out std_logic_vector(7 downto 0)
  );
end dec3to8_str;

architecture struktura of dec3to8_str is
  component dec2to4
    port (
      a  : in  std_logic_vector(1 downto 0);
      en : in  std_logic;
      y  : out std_logic_vector(3 downto 0)
    );
  end component;

  signal en0, en1 : std_logic;
begin

  -- a(2) bira koji dekoder radi
  en0 <= en and not a(2);
  en1 <= en and a(2);

  u0: dec2to4 port map (a => a(1 downto 0), en => en0, y => y(3 downto 0));
  u1: dec2to4 port map (a => a(1 downto 0), en => en1, y => y(7 downto 4));

end struktura;
