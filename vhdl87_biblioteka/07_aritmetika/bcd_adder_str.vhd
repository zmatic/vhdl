-- bcd_adder_str: BCD sabirac preko dva adder4

library ieee;
use ieee.std_logic_1164.all;

entity bcd_adder_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(3 downto 0);
    cout : out std_logic
  );
end bcd_adder_str;

architecture struktura of bcd_adder_str is
  component adder4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  signal t, kor : std_logic_vector(3 downto 0);
  signal c, k, nula : std_logic;
begin

  nula <= '0';

  u0: adder4 port map (a => a, b => b, cin => cin, s => t, cout => c);

  -- korekcija je potrebna kada je zbir veci od 9
  k   <= c or (t(3) and t(2)) or (t(3) and t(1));
  kor <= '0' & k & k & '0';

  u1: adder4 port map (a => t, b => kor, cin => nula, s => s, cout => open);

  cout <= k;

end struktura;
