-- dff_ms_str: D flip-flop (master-slave) preko dva D leca

library ieee;
use ieee.std_logic_1164.all;

entity dff_ms_str is
  port (
    clk, d : in  std_logic;
    q      : out std_logic
  );
end dff_ms_str;

architecture struktura of dff_ms_str is
  component d_latch
    port (
      d, en : in  std_logic;
      q     : out std_logic
    );
  end component;

  signal clk_n, qm : std_logic;
begin

  clk_n <= not clk;

  u0: d_latch port map (d => d,  en => clk_n, q => qm);   -- master
  u1: d_latch port map (d => qm, en => clk,   q => q);    -- slave

end struktura;
