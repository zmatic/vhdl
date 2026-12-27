-- dff_en_str: D flip-flop sa dozvolom upisa preko mux2 i dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity dff_en_str is
  port (
    clk, rst, en, d : in  std_logic;
    q               : out std_logic
  );
end dff_en_str;

architecture struktura of dff_en_str is
  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal di, qi : std_logic;
begin

  -- en=0 vraca staru vrednost, en=1 propusta novu
  u0: mux2   port map (a => qi, b => d, s => en, y => di);
  u1: dff_ar port map (clk => clk, rst => rst, d => di, q => qi);

  q <= qi;

end struktura;
