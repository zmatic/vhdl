-- Testbenc za ram32x4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 11_memorija/ram16x4.vhd \
--     08_flipflop/dff.vhd \
--     02_mux/mux2_4bit.vhd \
--     11_memorija/ram32x4_str.vhd \
--     11_memorija/tb_ram32x4_str.vhd \
--     -top tb_ram32x4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ram32x4_str is
end tb_ram32x4_str;

architecture sim of tb_ram32x4_str is

  component ram32x4_str
    port (
      clk, we : in  std_logic;
      addr    : in  std_logic_vector(4 downto 0);
      din     : in  std_logic_vector(3 downto 0);
      dout    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, we : std_logic := '0';
  signal addr    : std_logic_vector(4 downto 0) := (others => '0');
  signal din     : std_logic_vector(3 downto 0) := (others => '0');
  signal dout    : std_logic_vector(3 downto 0);
  signal kraj    : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: ram32x4_str port map (
    clk  => clk,
    we   => we,
    addr => addr,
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
    -- upis u sve lokacije
    we <= '1';
    for i in 0 to 31 loop
      addr <= std_logic_vector(to_unsigned(i, 5));
      din  <= std_logic_vector(to_unsigned((7 * i + i / 16 + 3) mod 16, 4));
      wait for 10 ns;
    end loop;

    -- citanje svih lokacija, we=0 pa din ne sme da se upise
    we <= '0'; din <= "1111";
    for i in 0 to 31 loop
      addr <= std_logic_vector(to_unsigned(i, 5)); wait for 10 ns;
      assert dout = std_logic_vector(to_unsigned((7 * i + i / 16 + 3) mod 16, 4))
        report "GRESKA: citanje" severity error;
    end loop;
    addr <= std_logic_vector(to_unsigned(0, 5)); wait for 10 ns;
    assert dout = "0011"
      report "GRESKA: lokacija 0 je ostala ista" severity error;
    addr <= std_logic_vector(to_unsigned(31, 5)); wait for 3 ns;
    assert dout = "0011"
      report "GRESKA: promena pre rastuce ivice" severity error;
    wait for 7 ns;
    assert dout = std_logic_vector(to_unsigned((7 * 31 + 31 / 16 + 3) mod 16, 4))
      report "GRESKA: poslednja lokacija je ostala ista" severity error;

    assert false report "KRAJ TESTA: ram32x4_str" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
