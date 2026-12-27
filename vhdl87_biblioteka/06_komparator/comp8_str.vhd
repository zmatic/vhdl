-- comp8_str: 8-bitni komparator preko dva comp4

library ieee;
use ieee.std_logic_1164.all;

entity comp8_str is
  port (
    a, b       : in  std_logic_vector(7 downto 0);
    gt, eq, lt : out std_logic
  );
end comp8_str;

architecture struktura of comp8_str is
  component comp4
    port (
      a, b       : in  std_logic_vector(3 downto 0);
      gt, eq, lt : out std_logic
    );
  end component;

  signal gt_lo, eq_lo, lt_lo : std_logic;
  signal gt_hi, eq_hi, lt_hi : std_logic;
begin

  u0: comp4 port map (a => a(3 downto 0), b => b(3 downto 0), gt => gt_lo, eq => eq_lo, lt => lt_lo);
  u1: comp4 port map (a => a(7 downto 4), b => b(7 downto 4), gt => gt_hi, eq => eq_hi, lt => lt_hi);

  -- donja polovina odlucuje samo kada su gornje jednake
  gt <= gt_hi or (eq_hi and gt_lo);
  lt <= lt_hi or (eq_hi and lt_lo);
  eq <= eq_hi and eq_lo;

end struktura;
