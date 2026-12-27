-- demux4_str: Demultiplekser 1 na 4 preko tri demux2

library ieee;
use ieee.std_logic_1164.all;

entity demux4_str is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(1 downto 0);
    y : out std_logic_vector(3 downto 0)
  );
end demux4_str;

architecture struktura of demux4_str is
  component demux2
    port (
      d, s : in  std_logic;
      y    : out std_logic_vector(1 downto 0)
    );
  end component;

  signal t : std_logic_vector(1 downto 0);
begin

  u0: demux2 port map (d => d,    s => s(1), y => t);
  u1: demux2 port map (d => t(0), s => s(0), y => y(1 downto 0));
  u2: demux2 port map (d => t(1), s => s(0), y => y(3 downto 2));

end struktura;
