-- cnt4_gray_str: Brojac u Grejovom kodu preko cnt4_up i bin2gray

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_gray_str is
  port (
    clk, rst, en : in  std_logic;
    q            : out std_logic_vector(3 downto 0)
  );
end cnt4_gray_str;

architecture struktura of cnt4_gray_str is
  component cnt4_up
    port (
      clk, rst, en : in  std_logic;
      q            : out std_logic_vector(3 downto 0);
      cout         : out std_logic
    );
  end component;

  component bin2gray
    port (
      b : in  std_logic_vector(3 downto 0);
      g : out std_logic_vector(3 downto 0)
    );
  end component;

  signal b : std_logic_vector(3 downto 0);
begin

  u0: cnt4_up  port map (clk => clk, rst => rst, en => en, q => b, cout => open);
  u1: bin2gray port map (b => b, g => q);

end struktura;
