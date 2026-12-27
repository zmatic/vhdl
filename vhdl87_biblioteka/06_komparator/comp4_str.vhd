-- comp4_str: 4-bitni komparator preko cetiri comp1

library ieee;
use ieee.std_logic_1164.all;

entity comp4_str is
  port (
    a, b       : in  std_logic_vector(3 downto 0);
    gt, eq, lt : out std_logic
  );
end comp4_str;

architecture struktura of comp4_str is
  component comp1
    port (
      a, b       : in  std_logic;
      gt, eq, lt : out std_logic
    );
  end component;

  signal g, e, l : std_logic_vector(3 downto 0);
begin

  u0: comp1 port map (a => a(0), b => b(0), gt => g(0), eq => e(0), lt => l(0));
  u1: comp1 port map (a => a(1), b => b(1), gt => g(1), eq => e(1), lt => l(1));
  u2: comp1 port map (a => a(2), b => b(2), gt => g(2), eq => e(2), lt => l(2));
  u3: comp1 port map (a => a(3), b => b(3), gt => g(3), eq => e(3), lt => l(3));

  -- odlucuje najvisi bit na kome se brojevi razlikuju
  gt <= g(3) or (e(3) and g(2)) or (e(3) and e(2) and g(1)) or (e(3) and e(2) and e(1) and g(0));
  lt <= l(3) or (e(3) and l(2)) or (e(3) and e(2) and l(1)) or (e(3) and e(2) and e(1) and l(0));
  eq <= e(3) and e(2) and e(1) and e(0);

end struktura;
