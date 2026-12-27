-- univ_shift4_str: Univerzalni pomeracki registar preko cetiri mux4 i cetiri dff_ar

library ieee;
use ieee.std_logic_1164.all;

entity univ_shift4_str is
  port (
    clk, rst : in  std_logic;
    mode     : in  std_logic_vector(1 downto 0);
    sr, sl   : in  std_logic;
    d        : in  std_logic_vector(3 downto 0);
    q        : out std_logic_vector(3 downto 0)
  );
end univ_shift4_str;

architecture struktura of univ_shift4_str is
  component mux4
    port (
      d : in  std_logic_vector(3 downto 0);
      s : in  std_logic_vector(1 downto 0);
      y : out std_logic
    );
  end component;

  component dff_ar
    port (
      clk, rst, d : in  std_logic;
      q           : out std_logic
    );
  end component;

  signal m0, m1, m2, m3 : std_logic_vector(3 downto 0);   -- ulazi u multipleksere
  signal di, r : std_logic_vector(3 downto 0);
begin

  -- redosled: upis & ulevo & udesno & pamti
  m0 <= d(0) & sl   & r(1) & r(0);
  m1 <= d(1) & r(0) & r(2) & r(1);
  m2 <= d(2) & r(1) & r(3) & r(2);
  m3 <= d(3) & r(2) & sr   & r(3);

  x0: mux4 port map (d => m0, s => mode, y => di(0));
  x1: mux4 port map (d => m1, s => mode, y => di(1));
  x2: mux4 port map (d => m2, s => mode, y => di(2));
  x3: mux4 port map (d => m3, s => mode, y => di(3));

  u0: dff_ar port map (clk => clk, rst => rst, d => di(0), q => r(0));
  u1: dff_ar port map (clk => clk, rst => rst, d => di(1), q => r(1));
  u2: dff_ar port map (clk => clk, rst => rst, d => di(2), q => r(2));
  u3: dff_ar port map (clk => clk, rst => rst, d => di(3), q => r(3));

  q <= r;

end struktura;
