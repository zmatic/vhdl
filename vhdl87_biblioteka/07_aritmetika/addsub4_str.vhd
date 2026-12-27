-- addsub4_str: 4-bitni sabirac/oduzimac preko cetiri potpuna sabiraca i XOR kola

library ieee;
use ieee.std_logic_1164.all;

entity addsub4_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    sub  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end addsub4_str;

architecture struktura of addsub4_str is
  component full_adder
    port (
      a, b, cin : in  std_logic;
      s, cout   : out std_logic
    );
  end component;

  signal bx : std_logic_vector(3 downto 0);
  signal c1, c2, c3 : std_logic;
begin

  -- za sub=1 bitovi b se invertuju, a sub ulazi kao pocetni prenos
  bx(0) <= b(0) xor sub;
  bx(1) <= b(1) xor sub;
  bx(2) <= b(2) xor sub;
  bx(3) <= b(3) xor sub;

  u0: full_adder port map (a => a(0), b => bx(0), cin => sub, s => s(0), cout => c1);
  u1: full_adder port map (a => a(1), b => bx(1), cin => c1,  s => s(1), cout => c2);
  u2: full_adder port map (a => a(2), b => bx(2), cin => c2,  s => s(2), cout => c3);
  u3: full_adder port map (a => a(3), b => bx(3), cin => c3,  s => s(3), cout => cout);

end struktura;
