-- tff_str: T flip-flop preko dff_ar i XOR kola

library ieee;
use ieee.std_logic_1164.all;

entity tff_str is
  port (
    clk, rst, t : in  std_logic;
    q           : out std_logic
  );
end tff_str;

architecture struktura of tff_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal di, qi : std_logic;
begin

  di <= t xor qi;

  u0: dff_ar port map (clk => clk, rst => rst, d => di, q => qi);

  q <= qi;

end struktura;
