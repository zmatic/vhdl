-- demux8_str: Demultiplekser 1 na 8 preko jednog demux2 i dva demux4

library ieee;
use ieee.std_logic_1164.all;

entity demux8_str is
  port (
    d : in  std_logic;
    s : in  std_logic_vector(2 downto 0);
    y : out std_logic_vector(7 downto 0)
  );
end demux8_str;

architecture struktura of demux8_str is
  component demux2
    port (
      d, s : in  std_logic;
      y    : out std_logic_vector(1 downto 0)
    );
  end component;

  component demux4
    port (
      d : in  std_logic;
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic_vector(3 downto 0)
    );
  end component;

  signal t : std_logic_vector(1 downto 0);
begin

  u0: demux2 port map (d => d,    s => s(2),          y => t);
  u1: demux4 port map (d => t(0), s => s(1 downto 0), y => y(3 downto 0));
  u2: demux4 port map (d => t(1), s => s(1 downto 0), y => y(7 downto 4));

end struktura;
