-- alu4: 4-bitna ALU: 000 a+b, 001 a-b, 010 AND, 011 OR, 100 XOR, 101 NOT a, 110 pomeraj ulevo, 111 pomeraj udesno

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu4 is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    op   : in  std_logic_vector(2 downto 0);
    y    : out std_logic_vector(3 downto 0);
    zero : out std_logic
  );
end alu4;

architecture ponasanje of alu4 is
  signal rez : std_logic_vector(3 downto 0);
begin

  process (a, b, op)
  begin
    case op is
      when "000"  => rez <= std_logic_vector(unsigned(a) + unsigned(b));
      when "001"  => rez <= std_logic_vector(unsigned(a) - unsigned(b));
      when "010"  => rez <= a and b;
      when "011"  => rez <= a or b;
      when "100"  => rez <= a xor b;
      when "101"  => rez <= not a;
      when "110"  => rez <= a(2) & a(1) & a(0) & '0';
      when others => rez <= '0' & a(3 downto 1);
    end case;
  end process;

  y    <= rez;
  zero <= '1' when rez = "0000" else '0';

end ponasanje;
