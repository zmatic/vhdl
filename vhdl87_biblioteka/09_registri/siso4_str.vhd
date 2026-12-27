-- siso4_str: SISO registar preko cetiri dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity siso4_str is
  port (
    clk, rst, si : in  std_logic;
    so           : out std_logic
  );
end siso4_str;

architecture struktura of siso4_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal q0, q1, q2 : std_logic;
begin

  u0: dff_ar port map (clk => clk, rst => rst, d => si, q => q0);
  u1: dff_ar port map (clk => clk, rst => rst, d => q0, q => q1);
  u2: dff_ar port map (clk => clk, rst => rst, d => q1, q => q2);
  u3: dff_ar port map (clk => clk, rst => rst, d => q2, q => so);

end struktura;
