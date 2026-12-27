-- mux4_4bit_str: 4-bitni multiplekser 4 na 1 preko tri mux2_4bit

library ieee;
use ieee.std_logic_1164.all;

entity mux4_4bit_str is
  port (
    a, b, c, d : in  std_logic_vector(3 downto 0);
    s          : in  std_logic_vector(1 downto 0);
    y          : out std_logic_vector(3 downto 0)
  );
end mux4_4bit_str;

architecture struktura of mux4_4bit_str is
  component mux2_4bit
    port (
      a, b : in  std_logic_vector(3 downto 0);
      s    : in  std_logic;
      y    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal t0, t1 : std_logic_vector(3 downto 0);
begin

  u0: mux2_4bit port map (a => a, b => b, s => s(0), y => t0);
  u1: mux2_4bit port map (a => c, b => d, s => s(0), y => t1);
  u2: mux2_4bit port map (a => t0, b => t1, s => s(1), y => y);

end struktura;
