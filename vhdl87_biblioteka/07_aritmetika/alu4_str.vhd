-- alu4_str: 4-bitna ALU preko addsub4 i tri 4-bitna multipleksera

library ieee;
use ieee.std_logic_1164.all;

entity alu4_str is
  port (
    a, b : in  std_logic_vector(3 downto 0);
    op   : in  std_logic_vector(2 downto 0);
    y    : out std_logic_vector(3 downto 0);
    zero : out std_logic
  );
end alu4_str;

architecture struktura of alu4_str is
  component addsub4
    port (
      a, b : in  std_logic_vector(3 downto 0);
      sub  : in  std_logic;
      s    : out std_logic_vector(3 downto 0);
      cout : out std_logic
    );
  end component;

  component mux4_4bit
    port (
      a, b, c, d : in  std_logic_vector(3 downto 0);
      s          : in  std_logic_vector(1 downto 0);
      y          : out std_logic_vector(3 downto 0)
    );
  end component;

  component mux2_4bit
    port (
      a, b : in  std_logic_vector(3 downto 0);
      s    : in  std_logic;
      y    : out std_logic_vector(3 downto 0)
    );
  end component;

  signal r_as, r_and, r_or, r_xor, r_not, r_shl, r_shr : std_logic_vector(3 downto 0);
  signal m0, m1, rez : std_logic_vector(3 downto 0);
begin

  -- op(0) bira sabiranje ili oduzimanje
  u0: addsub4 port map (a => a, b => b, sub => op(0), s => r_as, cout => open);

  r_and <= a and b;
  r_or  <= a or b;
  r_xor <= a xor b;
  r_not <= not a;
  r_shl <= a(2) & a(1) & a(0) & '0';
  r_shr <= '0' & a(3 downto 1);

  -- izbor rezultata
  u1: mux4_4bit port map (a => r_as,  b => r_as,  c => r_and, d => r_or,  s => op(1 downto 0), y => m0);
  u2: mux4_4bit port map (a => r_xor, b => r_not, c => r_shl, d => r_shr, s => op(1 downto 0), y => m1);
  u3: mux2_4bit port map (a => m0, b => m1, s => op(2), y => rez);

  y    <= rez;
  zero <= not (rez(3) or rez(2) or rez(1) or rez(0));

end struktura;
