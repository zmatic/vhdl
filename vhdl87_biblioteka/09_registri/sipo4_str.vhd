-- sipo4_str: SIPO registar preko cetiri dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity sipo4_str is
  port (
    clk, rst, si : in  std_logic;
    q            : out std_logic_vector(3 downto 0)
  );
end sipo4_str;

architecture struktura of sipo4_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal r : std_logic_vector(3 downto 0);
begin

  u0: dff_ar port map (clk => clk, rst => rst, d => si,   q => r(0));
  u1: dff_ar port map (clk => clk, rst => rst, d => r(0), q => r(1));
  u2: dff_ar port map (clk => clk, rst => rst, d => r(1), q => r(2));
  u3: dff_ar port map (clk => clk, rst => rst, d => r(2), q => r(3));

  q <= r;

end struktura;
