-- edge_det_str: Detektor rastuce ivice preko dva dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity edge_det_str is
  port (
    clk, rst, x : in  std_logic;
    y           : out std_logic
  );
end edge_det_str;

architecture struktura of edge_det_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal x1, x2 : std_logic;
begin

  u0: dff_ar port map (clk => clk, rst => rst, d => x,  q => x1);
  u1: dff_ar port map (clk => clk, rst => rst, d => x1, q => x2);

  y <= x1 and not x2;

end struktura;
