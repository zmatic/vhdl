-- mult4_str: Mnozac 4x4 preko tri adder4 (sabiranje parcijalnih proizvoda)

library ieee;
use ieee.std_logic_1164.all;

entity mult4_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    p    : out std_logic_vector(7 downto 0)
  );
end mult4_str;

architecture struktura of mult4_str is
  component adder4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  signal pp0, pp1, pp2, pp3 : std_logic_vector(3 downto 0);   -- parcijalni proizvodi
  signal x1, x2, x3 : std_logic_vector(3 downto 0);           -- pomereni medjuzbirovi
  signal s1, s2, s3 : std_logic_vector(3 downto 0);
  signal c1, c2, c3 : std_logic;
  signal nula : std_logic;
begin

  nula <= '0';

  pp0 <= a when b(0) = '1' else "0000";
  pp1 <= a when b(1) = '1' else "0000";
  pp2 <= a when b(2) = '1' else "0000";
  pp3 <= a when b(3) = '1' else "0000";

  x1 <= '0' & pp0(3 downto 1);
  u0: adder4 port map (a => x1, b => pp1, cin => nula, s => s1, cout => c1);

  x2 <= c1 & s1(3 downto 1);
  u1: adder4 port map (a => x2, b => pp2, cin => nula, s => s2, cout => c2);

  x3 <= c2 & s2(3 downto 1);
  u2: adder4 port map (a => x3, b => pp3, cin => nula, s => s3, cout => c3);

  p(0) <= pp0(0);
  p(1) <= s1(0);
  p(2) <= s2(0);
  p(6 downto 3) <= s3;
  p(7) <= c3;

end struktura;
