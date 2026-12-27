-- piso4_str: PISO registar preko cetiri mux2 i cetiri dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity piso4_str is
  port (
    clk, rst, load : in  std_logic;
    d              : in  std_logic_vector(3 downto 0);
    so             : out std_logic
  );
end piso4_str;

architecture struktura of piso4_str is
  component mux2
    port (
      a, b, s : in  std_logic;
      y       : out std_logic
    );
  end component;

  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal di, r : std_logic_vector(3 downto 0);
  signal nula : std_logic;
begin

  nula <= '0';

  -- load=0 pomera, load=1 upisuje d
  m0: mux2 port map (a => nula, b => d(0), s => load, y => di(0));
  m1: mux2 port map (a => r(0), b => d(1), s => load, y => di(1));
  m2: mux2 port map (a => r(1), b => d(2), s => load, y => di(2));
  m3: mux2 port map (a => r(2), b => d(3), s => load, y => di(3));

  u0: dff_ar port map (clk => clk, rst => rst, d => di(0), q => r(0));
  u1: dff_ar port map (clk => clk, rst => rst, d => di(1), q => r(1));
  u2: dff_ar port map (clk => clk, rst => rst, d => di(2), q => r(2));
  u3: dff_ar port map (clk => clk, rst => rst, d => di(3), q => r(3));

  so <= r(3);

end struktura;
