-- jkff_str: JK flip-flop preko dff_ar i logickih kola

library ieee;
use ieee.std_logic_1164.all;

entity jkff_str is
  port (
    clk, rst, j, k : in  std_logic;
    q              : out std_logic
  );
end jkff_str;

architecture struktura of jkff_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal di, qi : std_logic;
begin

  -- karakteristicna jednacina: Q+ = J*Q' + K'*Q
  di <= (j and not qi) or (not k and qi);

  u0: dff_ar port map (clk => clk, rst => rst, d => di, q => qi);

  q <= qi;

end struktura;
