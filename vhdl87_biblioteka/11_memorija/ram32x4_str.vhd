-- ram32x4_str: RAM 32x4 preko dva ram16x4

library ieee;
use ieee.std_logic_1164.all;

entity ram32x4_str is
  port (
    clk, we : in  std_logic;
    addr    : in  std_logic_vector(4 downto 0);
    din     : in  std_logic_vector(3 downto 0);
    dout    : out std_logic_vector(3 downto 0)
  );
end ram32x4_str;

architecture struktura of ram32x4_str is
  component ram16x4
    port (
      clk, we : in  std_logic;
      addr    : in  std_logic_vector(3 downto 0);
      din     : in  std_logic_vector(3 downto 0);
      dout    : out std_logic_vector(3 downto 0)
    );
  end component;

  component dff
    port (
      clk, d : in  std_logic;
      q      : out std_logic
    );
  end component;

  component mux2_4bit
    port (
      a, b : in  std_logic_vector(3 downto 0);
      s    : in  std_logic;
      y    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal we0, we1, sel : std_logic;
  signal d0, d1 : std_logic_vector(3 downto 0);
begin

  -- najvisi bit adrese bira memoriju
  we0 <= we and not addr(4);
  we1 <= we and addr(4);

  u0: ram16x4 port map (clk => clk, we => we0, addr => addr(3 downto 0), din => din, dout => d0);
  u1: ram16x4 port map (clk => clk, we => we1, addr => addr(3 downto 0), din => din, dout => d1);

  -- citanje kasni jedan takt, pa mora da kasni i izbor memorije
  u2: dff       port map (clk => clk, d => addr(4), q => sel);
  u3: mux2_4bit port map (a => d0, b => d1, s => sel, y => dout);

end struktura;
