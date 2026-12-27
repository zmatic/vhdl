-- d_latch_str: D lec preko jednog SR leca

library ieee;
use ieee.std_logic_1164.all;

entity d_latch_str is
  port (
    d, en : in  std_logic;
    q     : out std_logic
  );
end d_latch_str;

architecture struktura of d_latch_str is
  component sr_latch
    port (
      s, r : in  std_logic;
      q    : out std_logic
    );
  end component;

  signal s, r : std_logic;
begin

  s <= en and d;
  r <= en and not d;

  u0: sr_latch port map (s => s, r => r, q => q);

end struktura;
