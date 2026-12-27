-- cnt_00_59_str: Dvocifreni brojac 00 do 59 (sekunde, minuti) preko cnt_mod10 i cnt_mod6

library ieee;
use ieee.std_logic_1164.all;

entity cnt_00_59_str is
  port (
    clk, rst, en : in  std_logic;
    jed, des     : out std_logic_vector(3 downto 0);
    cout         : out std_logic
  );
end cnt_00_59_str;

architecture struktura of cnt_00_59_str is
  component cnt_mod10
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  component cnt_mod6
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  signal c : std_logic;
begin

  u0: cnt_mod10 port map (clk => clk, rst => rst, en => en, q => jed, cout => c);
  u1: cnt_mod6  port map (clk => clk, rst => rst, en => c,  q => des, cout => cout);

end struktura;
