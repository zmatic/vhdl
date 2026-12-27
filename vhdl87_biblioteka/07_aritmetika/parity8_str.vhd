-- parity8_str: Generator parnosti za 8 bita preko dva parity4

library ieee;
use ieee.std_logic_1164.all;

entity parity8_str is
  port (
    d : in  std_logic_vector(7 downto 0);
    p : out std_logic
  );
end parity8_str;

architecture struktura of parity8_str is
  component parity4
    port (
      d : in  std_logic_vector(3 downto 0);
      p : out std_logic
    );
  end component;

  signal p0, p1 : std_logic;
begin

  u0: parity4 port map (d => d(3 downto 0), p => p0);
  u1: parity4 port map (d => d(7 downto 4), p => p1);

  p <= p0 xor p1;

end struktura;
