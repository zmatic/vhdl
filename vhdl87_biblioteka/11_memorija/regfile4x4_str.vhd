-- regfile4x4_str: Registarski fajl 4x4 preko dec2to4, cetiri reg4 i mux4_4bit

library ieee;
use ieee.std_logic_1164.all;

entity regfile4x4_str is
  port (
    clk, rst, we : in  std_logic;
    wa, ra       : in  std_logic_vector(1 downto 0);
    din          : in  std_logic_vector(3 downto 0);
    dout         : out std_logic_vector(3 downto 0)
  );
end regfile4x4_str;

architecture struktura of regfile4x4_str is
  component dec2to4
    port (
      a  : in  std_logic_vector(1 downto 0);
      en : in  std_logic;
      y  : out std_logic_vector(3 downto 0)
    );
  end component;

  component reg4
    port (
      clk, rst, en : in  std_logic;
      d            : in  std_logic_vector(3 downto 0);
      q            : out std_logic_vector(3 downto 0)
    );
  end component;

  component mux4_4bit
    port (
      a, b, c, d : in  std_logic_vector(3 downto 0);
      s          : in  std_logic_vector(1 downto 0);
      y          : out std_logic_vector(3 downto 0)
    );
  end component;

  signal en : std_logic_vector(3 downto 0);
  signal r0, r1, r2, r3 : std_logic_vector(3 downto 0);
begin

  -- dekoder bira registar u koji se upisuje
  u0: dec2to4 port map (a => wa, en => we, y => en);

  u1: reg4 port map (clk => clk, rst => rst, en => en(0), d => din, q => r0);
  u2: reg4 port map (clk => clk, rst => rst, en => en(1), d => din, q => r1);
  u3: reg4 port map (clk => clk, rst => rst, en => en(2), d => din, q => r2);
  u4: reg4 port map (clk => clk, rst => rst, en => en(3), d => din, q => r3);

  -- multiplekser bira registar koji se cita
  u5: mux4_4bit port map (a => r0, b => r1, c => r2, d => r3, s => ra, y => dout);

end struktura;
