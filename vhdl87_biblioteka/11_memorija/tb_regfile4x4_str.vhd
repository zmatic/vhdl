-- Testbenc za regfile4x4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 04_dekoder/dec2to4.vhd \
--     09_registri/reg4.vhd \
--     02_mux/mux4_4bit.vhd \
--     11_memorija/regfile4x4_str.vhd \
--     11_memorija/tb_regfile4x4_str.vhd \
--     -top tb_regfile4x4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_regfile4x4_str is
end tb_regfile4x4_str;

architecture sim of tb_regfile4x4_str is

  component regfile4x4_str
    port (
      clk, rst, we : in  std_logic;
      wa, ra       : in  std_logic_vector(1 downto 0);
      din          : in  std_logic_vector(3 downto 0);
      dout         : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, rst, we : std_logic := '0';
  signal wa, ra       : std_logic_vector(1 downto 0) := (others => '0');
  signal din          : std_logic_vector(3 downto 0) := (others => '0');
  signal dout         : std_logic_vector(3 downto 0);
  signal kraj         : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: regfile4x4_str port map (
    clk  => clk,
    rst  => rst,
    we   => we,
    wa   => wa,
    ra   => ra,
    din  => din,
    dout => dout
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
    rst <= '0';
    for i in 0 to 3 loop
      ra <= std_logic_vector(to_unsigned(i, 2)); wait for 10 ns;
      assert dout = "0000"
        report "GRESKA: reset" severity error;
    end loop;

    -- upis u sva cetiri registra
    we <= '1';
    for i in 0 to 3 loop
      wa  <= std_logic_vector(to_unsigned(i, 2));
      din <= std_logic_vector(to_unsigned(3 * i + 5, 4));
      wait for 10 ns;
    end loop;

    -- we=0, upis ne sme da se desi
    we <= '0'; wa <= "00"; din <= "1111"; wait for 10 ns;

    for i in 0 to 3 loop
      ra <= std_logic_vector(to_unsigned(i, 2)); wait for 10 ns;
      assert dout = std_logic_vector(to_unsigned(3 * i + 5, 4))
        report "GRESKA: citanje" severity error;
    end loop;

    -- pre rastuce ivice izlaz ne sme da se promeni
    we <= '1'; wa <= "11"; din <= "0000"; wait for 3 ns;
    assert dout = std_logic_vector(to_unsigned(14, 4))
      report "GRESKA: promena pre rastuce ivice" severity error;

    assert false report "KRAJ TESTA: regfile4x4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
