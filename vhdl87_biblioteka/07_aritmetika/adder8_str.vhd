-- adder8_str: 8-bitni sabirac preko dva adder4

library ieee;
use ieee.std_logic_1164.all;

entity adder8_str is
  port (
    a, b : in  std_logic_vector(7 downto 0);
    cin  : in  std_logic;
    s    : out std_logic_vector(7 downto 0);
    cout : out std_logic
  );
end adder8_str;

architecture struktura of adder8_str is
  component adder4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  signal c4 : std_logic;
begin

  u0: adder4 port map (a => a(3 downto 0), b => b(3 downto 0), cin => cin, s => s(3 downto 0), cout => c4);
  u1: adder4 port map (a => a(7 downto 4), b => b(7 downto 4), cin => c4,  s => s(7 downto 4), cout => cout);

end struktura;
