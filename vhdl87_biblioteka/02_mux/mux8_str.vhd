-- mux8_str: Multiplekser 8 na 1 preko dva mux4 i jednog mux2

library ieee;
use ieee.std_logic_1164.all;

entity mux8_str is
  port (
    d : in  std_logic_vector(7 downto 0);
    s : in  std_logic_vector(2 downto 0);
    y : out std_logic
  );
end mux8_str;

architecture struktura of mux8_str is
  component mux4
    port (
      d : in  std_logic_vector(3 downto 0);
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic
    );
  end component;

  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  signal t0, t1 : std_logic;
begin

  u0: mux4 port map (d => d(3 downto 0), s => s(1 downto 0), y => t0);
  u1: mux4 port map (d => d(7 downto 4), s => s(1 downto 0), y => t1);
  u2: mux2 port map (a => t0, b => t1, s => s(2), y => y);

end struktura;
