-- Testbenc za alu4
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/alu4.vhd \
--     07_aritmetika/tb_alu4.vhd \
--     -top tb_alu4

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_alu4 is
end tb_alu4;

architecture sim of tb_alu4 is

  component alu4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      op   : in  std_logic_vector(2 downto 0);
      y    : out std_logic_vector(3 downto 0);
      zero : out std_logic
    );
  end component;

  signal a, b : std_logic_vector(3 downto 0) := (others => '0');
  signal op   : std_logic_vector(2 downto 0) := (others => '0');
  signal y    : std_logic_vector(3 downto 0);
  signal zero : std_logic;

begin

  dut: alu4 port map (
    a    => a,
    b    => b,
    op   => op,
    y    => y,
    zero => zero
  );

  test: process
  begin
    for i in 0 to 15 loop
      for j in 0 to 15 loop
        a <= std_logic_vector(to_unsigned(i, 4));
        b <= std_logic_vector(to_unsigned(j, 4));
        wait for 10 ns;
        op <= "000"; wait for 10 ns;
        assert y = std_logic_vector(to_unsigned((i + j) mod 16, 4))
          report "GRESKA: a+b" severity error;
        assert (zero = '1') = ((i + j) mod 16 = 0)
          report "GRESKA: zero" severity error;
        op <= "001"; wait for 10 ns;
        assert y = std_logic_vector(to_unsigned((i - j) mod 16, 4))
          report "GRESKA: a-b" severity error;
        op <= "010"; wait for 10 ns;
        assert y = (a and b)
          report "GRESKA: and" severity error;
        op <= "011"; wait for 10 ns;
        assert y = (a or b)
          report "GRESKA: or" severity error;
        op <= "100"; wait for 10 ns;
        assert y = (a xor b)
          report "GRESKA: xor" severity error;
        op <= "101"; wait for 10 ns;
        assert y = std_logic_vector(to_unsigned(15 - i, 4))
          report "GRESKA: not a" severity error;
        op <= "110"; wait for 10 ns;
        assert y = std_logic_vector(to_unsigned((i * 2) mod 16, 4))
          report "GRESKA: pomeraj ulevo" severity error;
        op <= "111"; wait for 10 ns;
        assert y = std_logic_vector(to_unsigned(i / 2, 4))
          report "GRESKA: pomeraj udesno" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: alu4" severity note;
    wait;
  end process;

end sim;
