-- lfsr4_str: 4-bitni LFSR preko D flip-flopova i XOR kola

library ieee;
use ieee.std_logic_1164.all;

entity lfsr4_str is
  port (
    clk, rst : in  std_logic;
    q        : out std_logic_vector(3 downto 0)
  );
end lfsr4_str;

architecture struktura of lfsr4_str is
  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  component dff_as
    port (
      clk, set, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal r : std_logic_vector(3 downto 0);
  signal fb : std_logic;
begin

  fb <= r(3) xor r(2);

  -- bit 0 se pri resetu postavlja na 1
  u0: dff_as port map (clk => clk, set => rst, d => fb,   q => r(0));
  u1: dff_ar port map (clk => clk, rst => rst, d => r(0), q => r(1));
  u2: dff_ar port map (clk => clk, rst => rst, d => r(1), q => r(2));
  u3: dff_ar port map (clk => clk, rst => rst, d => r(2), q => r(3));

  q <= r;

end struktura;
