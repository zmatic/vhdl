-- reg4_str: 4-bitni registar preko cetiri dff_en

library ieee;
use ieee.std_logic_1164.all;

entity reg4_str is
  port (
    clk, rst, en : in  std_logic;
    d            : in  std_logic_vector(3 downto 0);
    q            : out std_logic_vector(3 downto 0)
  );
end reg4_str;

architecture struktura of reg4_str is
  component dff_en
    port (
      clk, rst, en, d : in  std_logic;
      q               : out std_logic
    );
  end component;
begin

  u0: dff_en port map (clk => clk, rst => rst, en => en, d => d(0), q => q(0));
  u1: dff_en port map (clk => clk, rst => rst, en => en, d => d(1), q => q(1));
  u2: dff_en port map (clk => clk, rst => rst, en => en, d => d(2), q => q(2));
  u3: dff_en port map (clk => clk, rst => rst, en => en, d => d(3), q => q(3));

end struktura;
