-- mux16_str: Multiplekser 16 na 1 preko pet mux4

library ieee;
use ieee.std_logic_1164.all;

entity mux16_str is
  port (
    d : in  std_logic_vector(15 downto 0);
    s : in  std_logic_vector(3 downto 0);
    y : out std_logic
  );
end mux16_str;

architecture struktura of mux16_str is
  component mux4
    port (
      d : in  std_logic_vector(3 downto 0);
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic
    );
  end component;

  signal t : std_logic_vector(3 downto 0);
begin

  -- prvi nivo: s(1..0) bira unutar grupe od 4
  u0: mux4 port map (d => d(3 downto 0),   s => s(1 downto 0), y => t(0));
  u1: mux4 port map (d => d(7 downto 4),   s => s(1 downto 0), y => t(1));
  u2: mux4 port map (d => d(11 downto 8),  s => s(1 downto 0), y => t(2));
  u3: mux4 port map (d => d(15 downto 12), s => s(1 downto 0), y => t(3));
  -- drugi nivo: s(3..2) bira grupu
  u4: mux4 port map (d => t, s => s(3 downto 2), y => y);

end struktura;
