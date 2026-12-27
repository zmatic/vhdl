-- srff_str: SR flip-flop preko dff_ar i logickih kola

library ieee;
use ieee.std_logic_1164.all;

entity srff_str is
  port (
    clk, rst, s, r : in  std_logic;
    q              : out std_logic
  );
end srff_str;

architecture struktura of srff_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal di, qi : std_logic;
begin

  di <= (s or qi) and not r;

  u0: dff_ar port map (clk => clk, rst => rst, d => di, q => qi);

  q <= qi;

end struktura;
