-- dff_sr_str: D flip-flop sa sinhronim resetom preko obicnog dff

library ieee;
use ieee.std_logic_1164.all;

entity dff_sr_str is
  port (
    clk, rst, d : in  std_logic;
    q           : out std_logic
  );
end dff_sr_str;

architecture struktura of dff_sr_str is
  component dff
    port (
      clk, d : in  std_logic;
      q      : out std_logic
    );
  end component;

  signal di : std_logic;
begin

  di <= d and not rst;

  u0: dff port map (clk => clk, d => di, q => q);

end struktura;
