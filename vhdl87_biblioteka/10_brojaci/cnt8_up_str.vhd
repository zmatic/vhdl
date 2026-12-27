-- cnt8_up_str: 8-bitni brojac navise preko dva cnt4_up

library ieee;
use ieee.std_logic_1164.all;

entity cnt8_up_str is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(7 downto 0);
    cout         : out std_logic
  );
end cnt8_up_str;

architecture struktura of cnt8_up_str is
  component cnt4_up
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  signal c : std_logic;
begin

  -- prenos nizeg brojaca dozvoljava rad viseg
  u0: cnt4_up port map (clk => clk, rst => rst, en => en, q => q(3 downto 0), cout => c);
  u1: cnt4_up port map (clk => clk, rst => rst, en => c,  q => q(7 downto 4), cout => cout);

end struktura;
