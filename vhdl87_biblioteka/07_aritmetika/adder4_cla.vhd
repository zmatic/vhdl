-- adder4_cla: 4-bitni sabirac sa ubrzanim prenosom (carry look-ahead)

library ieee;
use ieee.std_logic_1164.all;

entity adder4_cla is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end adder4_cla;

architecture ponasanje of adder4_cla is
  signal g, p : std_logic_vector(3 downto 0);
  signal c1, c2, c3 : std_logic;
begin

  g <= a and b;   -- generisanje prenosa
  p <= a xor b;   -- propagacija prenosa

  c1   <= g(0) or (p(0) and cin);
  c2   <= g(1) or (p(1) and g(0)) or (p(1) and p(0) and cin);
  c3   <= g(2) or (p(2) and g(1)) or (p(2) and p(1) and g(0)) or (p(2) and p(1) and p(0) and cin);
  cout <= g(3) or (p(3) and g(2)) or (p(3) and p(2) and g(1)) or (p(3) and p(2) and p(1) and g(0))
          or (p(3) and p(2) and p(1) and p(0) and cin);

  s(0) <= p(0) xor cin;
  s(1) <= p(1) xor c1;
  s(2) <= p(2) xor c2;
  s(3) <= p(3) xor c3;

end ponasanje;
