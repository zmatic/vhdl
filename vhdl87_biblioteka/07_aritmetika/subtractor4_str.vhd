-- subtractor4_str: 4-bitni oduzimac preko cetiri potpuna oduzimaca

library ieee;
use ieee.std_logic_1164.all;

entity subtractor4_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    bin  : in  std_logic;
    d    : out std_logic_vector(3 downto 0);
    bout : out std_logic
  );
end subtractor4_str;

architecture struktura of subtractor4_str is
  component full_subtractor
    port (
      a, b, bin : in  std_logic;
      d, bout   : out std_logic
    );
  end component;

  signal b1, b2, b3 : std_logic;
begin

  u0: full_subtractor port map (a => a(0), b => b(0), bin => bin, d => d(0), bout => b1);
  u1: full_subtractor port map (a => a(1), b => b(1), bin => b1,  d => d(1), bout => b2);
  u2: full_subtractor port map (a => a(2), b => b(2), bin => b2,  d => d(2), bout => b3);
  u3: full_subtractor port map (a => a(3), b => b(3), bin => b3,  d => d(3), bout => bout);

end struktura;
