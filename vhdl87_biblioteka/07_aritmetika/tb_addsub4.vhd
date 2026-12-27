-- Testbenc za addsub4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/addsub4.vhd \
--     07_aritmetika/tb_addsub4.vhd \
--     -top tb_addsub4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_addsub4 is
end tb_addsub4;

architecture sim of tb_addsub4 is

  component addsub4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      sub  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal sub  : std_logic := '0';
  signal s    : std_logic_vector(3 downto 0);
  signal cout : std_logic;

begin

  dut: addsub4 port map (
    a    => a,
    b    => b,
    sub  => sub,
    s    => s,
    cout => cout
  );

  test: process
  begin
    sub <= '0';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i + j) mod 16, 4))
          report "GRESKA: sabiranje" severity error;
        assert (cout = '1') = (i + j > 15)
          report "GRESKA: cout pri sabiranju" severity error;
      end loop;
    end loop;

    sub <= '1';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i - j) mod 16, 4))
          report "GRESKA: oduzimanje" severity error;
        assert (cout = '1') = (i >= j)
          report "GRESKA: cout pri oduzimanju" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: addsub4" severity note;
    wait;
  end process;

end sim;
