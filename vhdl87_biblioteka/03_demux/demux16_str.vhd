-- demux16_str: Demultiplekser 1 na 16 preko pet demux4

library ieee;
use ieee.std_logic_1164.all;

entity demux16_str is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(3 downto 0);
    y : out std_logic_vector(15 downto 0)
  );
end demux16_str;

architecture struktura of demux16_str is
  component demux4
    port (
      d : in  std_logic;
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  signal t : std_logic_vector(3 downto 0);
begin

  u0: demux4 port map (d => d,    s => s(3 downto 2), y => t);
  u1: demux4 port map (d => t(0), s => s(1 downto 0), y => y(3 downto 0));
  u2: demux4 port map (d => t(1), s => s(1 downto 0), y => y(7 downto 4));
  u3: demux4 port map (d => t(2), s => s(1 downto 0), y => y(11 downto 8));
  u4: demux4 port map (d => t(3), s => s(1 downto 0), y => y(15 downto 12));

end struktura;
