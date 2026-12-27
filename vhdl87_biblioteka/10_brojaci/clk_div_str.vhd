-- clk_div_str: Delitelj takta preko brojaca cnt4_up

library ieee;
use ieee.std_logic_1164.all;

entity clk_div_str is
  port (
    clk, rst                : in  std_logic;
    div2, div4, div8, div16 : out std_logic
  );
end clk_div_str;

architecture struktura of clk_div_str is
  component cnt4_up
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  signal q : std_logic_vector(3 downto 0);
  signal jedan : std_logic;
begin

  jedan <= '1';

  u0: cnt4_up port map (clk => clk, rst => rst, en => jedan, q => q, cout => open);

  div2  <= q(0);
  div4  <= q(1);
  div8  <= q(2);
  div16 <= q(3);

end struktura;
