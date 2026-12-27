-- Testbenc za adder8_str
-- Pokretanje iz glavnog foldera:
--   xrun -v200x 07_aritmetika/adder4.vhd \
--     07_aritmetika/adder8_str.vhd \
--     07_aritmetika/tb_adder8_str.vhd \
--     -top tb_adder8_str

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_adder8_str is
end tb_adder8_str;

architecture sim of tb_adder8_str is

  component adder8_str
    port (
      a, b : in  std_logic_vector(7 downto 0);
      cin  : in  std_logic;
      s    : out std_logic_vector(7 downto 0);
      cout : out std_logic
    );
  end component;

  signal a, b : std_logic_vector(7 downto 0) := (others => '0');
  signal cin  : std_logic := '0';
  signal s    : std_logic_vector(7 downto 0);
  signal cout : std_logic;

begin

  dut: adder8_str port map (
    a    => a,
    b    => b,
    cin  => cin,
    s    => s,
    cout => cout
  );

  test: process
  begin
    cin <= '0';
    for i in 0 to 255 loop
      for j in 0 to 255 loop
        a <= std_logic_vector(to_unsigned(i, 8));
        b <= std_logic_vector(to_unsigned(j, 8));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i + j) mod 256, 8))
          report "GRESKA: zbir, cin=0" severity error;
        assert (cout = '1') = (i + j > 255)
          report "GRESKA: cout, cin=0" severity error;
      end loop;
    end loop;

    cin <= '1';
    for i in 0 to 255 loop
      for j in 0 to 255 loop
        a <= std_logic_vector(to_unsigned(i, 8));
        b <= std_logic_vector(to_unsigned(j, 8));
        wait for 10 ns;
        assert s = std_logic_vector(to_unsigned((i + j + 1) mod 256, 8))
          report "GRESKA: zbir, cin=1" severity error;
        assert (cout = '1') = (i + j + 1 > 255)
          report "GRESKA: cout, cin=1" severity error;
      end loop;
    end loop;

    assert false report "KRAJ TESTA: adder8_str" severity note;
    wait;
  end process;

end sim;
