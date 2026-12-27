-- cnt_00_99_str: Dvocifreni BCD brojac 00 do 99 preko dva cnt_mod10

library ieee;
use ieee.std_logic_1164.all;

entity cnt_00_99_str is
  port (
    clk, rst, en : in  std_logic;
    jed, des     : out std_logic_vector(3 downto 0);
    cout         : out std_logic
  );
end cnt_00_99_str;

architecture struktura of cnt_00_99_str is
  component cnt_mod10
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  signal c : std_logic;
begin

  u0: cnt_mod10 port map (clk => clk, rst => rst, en => en, q => jed, cout => c);
  u1: cnt_mod10 port map (clk => clk, rst => rst, en => c,  q => des, cout => cout);

end struktura;
