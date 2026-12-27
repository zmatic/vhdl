-- Testbenc za subtractor4_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/full_subtractor.vhd \
--     07_aritmetika/subtractor4_str.vhd \
--     07_aritmetika/tb_subtractor4_str.vhd \
--     -top tb_subtractor4_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_subtractor4_str is
end tb_subtractor4_str;

architecture sim of tb_subtractor4_str is

  component subtractor4_str
    port (
      a, b : in  std_logic_vector(3 downto 0);
      bin  : in  std_logic;
      d    : out std_logic_vector(3 downto 0);
      bout : out std_logic
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal bin  : std_logic := '0';
  signal d    : std_logic_vector(3 downto 0);
  signal bout : std_logic;

begin

  dut: subtractor4_str port map (
    a    => a,
    b    => b,
    bin  => bin,
    d    => d,
    bout => bout
  );

  test: process
  begin
    bin <= '0';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert d = std_logic_vector(to_unsigned((i - j) mod 16, 4))
          report "GRESKA: razlika, bin=0" severity error;
        assert (bout = '1') = (i < j)
          report "GRESKA: bout, bin=0" severity error;
      end loop;
    end loop;

    bin <= '1';
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        assert d = std_logic_vector(to_unsigned((i - j - 1) mod 16, 4))
          report "GRESKA: razlika, bin=1" severity error;
        assert (bout = '1') = (i < j + 1)
          report "GRESKA: bout, bin=1" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: subtractor4_str" severity note;
    wait;
  end process;

end sim;
