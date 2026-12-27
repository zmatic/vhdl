-- Testbenc za univ_shift4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 02_mux/mux4.vhd \
--     08_flipflop/dff_ar.vhd \
--     09_registri/univ_shift4_str.vhd \
--     09_registri/tb_univ_shift4_str.vhd \
--     -top tb_univ_shift4_str

library ieee;
use ieee.std_logic_1164.all;

entity tb_univ_shift4_str is
end tb_univ_shift4_str;

architecture sim of tb_univ_shift4_str is

  component univ_shift4_str
    port (
      clk, rst : in  std_logic;
      mode     : in  std_logic_vector(1 downto 0);
      sr, sl   : in  std_logic;
      d        : in  std_logic_vector(3 downto 0);
      q        : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst : std_logic := '0';
  signal mode     : std_logic_vector(1 downto 0) := (others => '0');
  signal sr, sl   : std_logic := '0';
  signal d        : std_logic_vector(3 downto 0) := (others => '0');
  signal q        : std_logic_vector(3 downto 0);
  signal kraj     : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: univ_shift4_str port map (
    clk  => clk,
    rst  => rst,
    mode => mode,
    sr   => sr,
    sl   => sl,
    d    => d,
    q    => q
  );

  -- takt periode 10 ns, rastuca ivica na 5, 15, 25 ... ns
  takt: process
  begin
    while kraj = '0' loop
      clk <= '0'; wait for 5 ns;
      clk <= '1'; wait for 5 ns;
    end loop;
    wait;
  end process;

  test: process
  begin
    rst <= '1'; wait for 10 ns;
    assert q = "0000"
      report "GRESKA: reset" severity error;
    rst <= '0'; mode <= "11"; d <= "1001"; wait for 10 ns;
    assert q = "1001"
      report "GRESKA: paralelni upis" severity error;
    mode <= "00"; d <= "0110"; wait for 10 ns;
    assert q = "1001"
      report "GRESKA: pamti" severity error;
    mode <= "01"; sr <= '0'; sl <= '1'; wait for 10 ns;
    assert q = "0100"
      report "GRESKA: udesno, sr=0" severity error;
    sr <= '1'; sl <= '0'; wait for 10 ns;
    assert q = "1010"
      report "GRESKA: udesno, sr=1" severity error;
    mode <= "10"; sr <= '0'; sl <= '1'; wait for 10 ns;
    assert q = "0101"
      report "GRESKA: ulevo, sl=1" severity error;
    sr <= '1'; sl <= '0'; wait for 10 ns;
    assert q = "1010"
      report "GRESKA: ulevo, sl=0" severity error;

    -- pre rastuce ivice izlaz ne sme da se promeni
    wait for 3 ns;
    assert q = "1010"
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: univ_shift4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
