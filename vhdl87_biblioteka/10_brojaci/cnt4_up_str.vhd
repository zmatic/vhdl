-- cnt4_up_str: 4-bitni sinhroni brojac navise preko cetiri T flip-flopa

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_up_str is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0);
    cout         : out std_logic
  );
end cnt4_up_str;

architecture struktura of cnt4_up_str is
  component tff
    port (
      clk, rst, t : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal qi : std_logic_vector(3 downto 0);
  signal t1, t2, t3 : std_logic;
begin

  -- bit se menja kada su svi nizi bitovi jednaki 1
  t1 <= en and qi(0);
  t2 <= t1 and qi(1);
  t3 <= t2 and qi(2);

  u0: tff port map (clk => clk, rst => rst, t => en, q => qi(0));
  u1: tff port map (clk => clk, rst => rst, t => t1, q => qi(1));
  u2: tff port map (clk => clk, rst => rst, t => t2, q => qi(2));
  u3: tff port map (clk => clk, rst => rst, t => t3, q => qi(3));

  q    <= qi;
  cout <= t3 and qi(3);

end struktura;
