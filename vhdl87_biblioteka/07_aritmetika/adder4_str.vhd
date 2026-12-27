-- adder4_str: 4-bitni sabirac preko cetiri potpuna sabiraca (ripple carry)

library ieee;
use ieee.std_logic_1164.all;

entity adder4_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end adder4_str;

architecture struktura of adder4_str is
  component full_adder
    port (
      a, b, cin : in  std_logic;
      s, cout   : out std_logic
    );
  end component;

  signal c1, c2, c3 : std_logic;
begin

  u0: full_adder port map (a => a(0), b => b(0), cin => cin, s => s(0), cout => c1);
  u1: full_adder port map (a => a(1), b => b(1), cin => c1,  s => s(1), cout => c2);
  u2: full_adder port map (a => a(2), b => b(2), cin => c2,  s => s(2), cout => c3);
  u3: full_adder port map (a => a(3), b => b(3), cin => c3,  s => s(3), cout => cout);

end struktura;
