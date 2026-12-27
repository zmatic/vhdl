-- cnt4_load_str: Brojac sa paralelnim upisom preko adder4, mux2_4bit i reg4

library ieee;
use ieee.std_logic_1164.all;

entity cnt4_load_str is
  port (
    clk, rst, load, en : in  std_logic;
    d                  : in  std_logic_vector(3 downto 0);
    q                  : out std_logic_vector(3 downto 0)
  );
end cnt4_load_str;

architecture struktura of cnt4_load_str is
  component adder4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  component mux2_4bit
    port (
      a, b : in  std_logic_vector(3 downto 0);
      s    : in  std_logic;
      y    : out std_logic_vector(3 downto 0)
    );
  end component;

  component reg4
    port (
      clk, rst, en : in  std_logic;
      d            : in  std_logic_vector(3 downto 0);
      q            : out std_logic_vector(3 downto 0)
    );
  end component;

  signal qi, qnext, di, nule : std_logic_vector(3 downto 0);
  signal jedan, upis : std_logic;
begin

  nule  <= "0000";
  jedan <= '1';
  upis  <= load or en;

  u0: adder4    port map (a => qi, b => nule, cin => jedan, s => qnext, cout => open);   -- q + 1
  u1: mux2_4bit port map (a => qnext, b => d, s => load, y => di);
  u2: reg4      port map (clk => clk, rst => rst, en => upis, d => di, q => qi);

  q <= qi;

end struktura;
