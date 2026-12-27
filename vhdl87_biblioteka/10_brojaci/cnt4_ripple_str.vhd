-- cnt4_ripple_str: 4-bitni asinhroni (ripple) brojac navise preko cetiri T flip-flopa

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_ripple_str is
  port (
    clk, rst : in  std_logic;
    q        : out std_logic_vector(3 downto 0)
  );
end cnt4_ripple_str;

architecture struktura of cnt4_ripple_str is
  component tff
    port (
      clk, rst, t : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal qi, qn : std_logic_vector(3 downto 0);
  signal jedan : std_logic;
begin

  jedan <= '1';
  qn    <= not qi;

  -- takt svakog sledeceg flip-flopa je invertovani izlaz prethodnog
  u0: tff port map (clk => clk,   rst => rst, t => jedan, q => qi(0));
  u1: tff port map (clk => qn(0), rst => rst, t => jedan, q => qi(1));
  u2: tff port map (clk => qn(1), rst => rst, t => jedan, q => qi(2));
  u3: tff port map (clk => qn(2), rst => rst, t => jedan, q => qi(3));

  q <= qi;

end struktura;
