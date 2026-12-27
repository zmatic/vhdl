-- Testbenc za ram16x4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 11_memorija/ram16x4.vhd \
--     11_memorija/tb_ram16x4.vhd \
--     -top tb_ram16x4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_ram16x4 is
end tb_ram16x4;

architecture sim of tb_ram16x4 is

  component ram16x4
    port (
      clk, we : in  std_logic;
      addr    : in  std_logic_vector(3 downto 0);
      din     : in  std_logic_vector(3 downto 0);
      dout    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal clk, we : std_logic := '0';
  signal addr    : std_logic_vector(3 downto 0) := (others => '0');
  signal din     : std_logic_vector(3 downto 0) := (others => '0');
  signal dout    : std_logic_vector(3 downto 0);
  signal kraj    : std_logic := '0';   -- 1 zaustavlja takt

begin

  dut: ram16x4 port map (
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
    for i in 0 to 15 loop
      addr <= std_logic_vector(to_unsigned(i, 4));
      din  <= std_logic_vector(to_unsigned((7 * i + i / 16 + 3) mod 16, 4));
      wait for 10 ns;
    end loop;

    -- citanje svih lokacija, we=0 pa din ne sme da se upise
    we <= '0'; din <= "1111";
    for i in 0 to 15 loop
      addr <= std_logic_vector(to_unsigned(i, 4)); wait for 10 ns;
      assert dout = std_logic_vector(to_unsigned((7 * i + i / 16 + 3) mod 16, 4))
        report "GRESKA: citanje" severity error;
    end loop;
    addr <= std_logic_vector(to_unsigned(0, 4)); wait for 10 ns;
    assert dout = "0011"
      report "GRESKA: lokacija 0 je ostala ista" severity error;
    addr <= std_logic_vector(to_unsigned(15, 4)); wait for 3 ns;
    assert dout = "0011"
      report "GRESKA: promena pre rastuce ivice" severity error;
    wait for 7 ns;
    assert dout = std_logic_vector(to_unsigned((7 * 15 + 15 / 16 + 3) mod 16, 4))
      report "GRESKA: poslednja lokacija je ostala ista" severity error;

    assert false report "KRAJ TESTA: ram16x4" severity note;
    kraj <= '1';
    wait;
  end process;

end sim;
