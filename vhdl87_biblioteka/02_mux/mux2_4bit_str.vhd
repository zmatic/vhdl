-- mux2_4bit_str: 4-bitni multiplekser 2 na 1 preko cetiri mux2

library ieee;
use ieee.std_logic_1164.all;

entity mux2_4bit_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    s    : in  std_logic;
    y    : out std_logic_vector(3 downto 0)
  );
end mux2_4bit_str;

architecture struktura of mux2_4bit_str is
  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;
begin

  u0: mux2 port map (a => a(0), b => b(0), s => s, y => y(0));
  u1: mux2 port map (a => a(1), b => b(1), s => s, y => y(1));
  u2: mux2 port map (a => a(2), b => b(2), s => s, y => y(2));
  u3: mux2 port map (a => a(3), b => b(3), s => s, y => y(3));

end struktura;
