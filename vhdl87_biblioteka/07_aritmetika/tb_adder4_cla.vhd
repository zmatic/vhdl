-- Testbenc za adder4_cla
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/adder4_cla.vhd \
--     07_aritmetika/tb_adder4_cla.vhd \
--     -top tb_adder4_cla

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_adder4_cla is
end tb_adder4_cla;

architecture sim of tb_adder4_cla is

  component adder4_cla
    port (
      a, b : in  std_logic_vector(3 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal cin  : std_logic := '0';
  signal s    : std_logic_vector(3 downto 0);
  signal cout : std_logic;

begin

  dut: adder4_cla port map (
    a    => a,
    b    => b,
    cin  => cin,
    s    => s,
    cout => cout
  );

  test: process
  begin
    cin <= '0';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i + j) mod 16, 4))
          report "GRESKA: zbir, cin=0" severity error;
        assert (cout = '1') = (i + j > 15)
          report "GRESKA: cout, cin=0" severity error;
      end loop;
    end loop;

    cin <= '1';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i + j + 1) mod 16, 4))
          report "GRESKA: zbir, cin=1" severity error;
        assert (cout = '1') = (i + j + 1 > 15)
          report "GRESKA: cout, cin=1" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: adder4_cla" severity note;
    wait;
  end process;

end sim;
