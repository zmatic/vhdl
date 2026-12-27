-- full_adder_str: Potpuni sabirac preko dva polusabiraca

library ieee;
use ieee.std_logic_1164.all;

entity full_adder_str is
  port (
    a, b, cin : in  std_logic;
    s, cout   : out std_logic
  );
end full_adder_str;

architecture struktura of full_adder_str is
  component half_adder
    port (
      a, b    : in  std_logic;
      s, cout : out std_logic
    );
  end component;

  signal s1, c1, c2 : std_logic;
begin

  u0: half_adder port map (a => a,  b => b,   s => s1, cout => c1);
  u1: half_adder port map (a => s1, b => cin, s => s,  cout => c2);

  cout <= c1 or c2;

end struktura;
