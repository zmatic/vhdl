-- mux4_str: Multiplekser 4 na 1 preko tri mux2

library ieee;
use ieee.std_logic_1164.all;

entity mux4_str is
  port (
    d : in  std_logic_vector(3 downto 0);
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic
  );
end mux4_str;

architecture struktura of mux4_str is
  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  signal t0, t1 : std_logic;
begin

  -- prvi nivo: s(0) bira unutar para
  u0: mux2 port map (a => d(0), b => d(1), s => s(0), y => t0);
  u1: mux2 port map (a => d(2), b => d(3), s => s(0), y => t1);
  -- drugi nivo: s(1) bira par
  u2: mux2 port map (a => t0, b => t1, s => s(1), y => y);

end struktura;
