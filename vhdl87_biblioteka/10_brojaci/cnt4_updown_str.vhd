-- cnt4_updown_str: 4-bitni obostrani brojac preko cetiri T flip-flopa

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_updown_str is
  port (
    clk, rst, en, up : in  std_logic;
    q                : out std_logic_vector(3 downto 0)
  );
end cnt4_updown_str;

architecture struktura of cnt4_updown_str is
  component tff
    port (
      clk, rst, t : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal qi, x : std_logic_vector(3 downto 0);
  signal t1, t2, t3 : std_logic;
begin

  -- navise se gledaju jedinice, nanize nule
  x <= qi when up = '1' else not qi;

  t1 <= en and x(0);
  t2 <= t1 and x(1);
  t3 <= t2 and x(2);

  u0: tff port map (clk => clk, rst => rst, t => en, q => qi(0));
  u1: tff port map (clk => clk, rst => rst, t => t1, q => qi(1));
  u2: tff port map (clk => clk, rst => rst, t => t2, q => qi(2));
  u3: tff port map (clk => clk, rst => rst, t => t3, q => qi(3));

  q <= qi;

end struktura;
