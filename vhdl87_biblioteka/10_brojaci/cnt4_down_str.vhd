-- cnt4_down_str: 4-bitni sinhroni brojac nanize preko cetiri T flip-flopa

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_down_str is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0)
  );
end cnt4_down_str;

architecture struktura of cnt4_down_str is
  component tff
    port (
      clk, rst, t : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal qi : std_logic_vector(3 downto 0);
  signal t1, t2, t3 : std_logic;
begin

  -- bit se menja kada su svi nizi bitovi jednaki 0
  t1 <= en and not qi(0);
  t2 <= t1 and not qi(1);
  t3 <= t2 and not qi(2);

  u0: tff port map (clk => clk, rst => rst, t => en, q => qi(0));
  u1: tff port map (clk => clk, rst => rst, t => t1, q => qi(1));
  u2: tff port map (clk => clk, rst => rst, t => t2, q => qi(2));
  u3: tff port map (clk => clk, rst => rst, t => t3, q => qi(3));

  q <= qi;

end struktura;
