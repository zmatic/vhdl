-- reg8_str: 8-bitni registar preko dva reg4

library ieee;
use ieee.std_logic_1164.all;

entity reg8_str is
  port (
    clk, rst, en : in  std_logic;
    d            : in  std_logic_vector(7 downto 0);
    q            : out std_logic_vector(7 downto 0)
  );
end reg8_str;

architecture struktura of reg8_str is
  component reg4
    port (
      clk, rst, en : in  std_logic;
      d            : in  std_logic_vector(3 downto 0);
      q            : out std_logic_vector(3 downto 0)
    );
  end component;
begin

  u0: reg4 port map (clk => clk, rst => rst, en => en, d => d(3 downto 0), q => q(3 downto 0));
  u1: reg4 port map (clk => clk, rst => rst, en => en, d => d(7 downto 4), q => q(7 downto 4));

end struktura;
