library ieee;
use ieee.std_logic_1164.all;
entity tb_portes is end tb_portes;
architecture sim of tb_portes is
  signal a, b : std_logic := '0';
  signal s_not, s_or, s_and, s_nor, s_nand, s_xor, s_xnor : std_logic;
begin
  uut: entity work.portes
    port map (a, b, s_not, s_or, s_and, s_nor, s_nand, s_xor, s_xnor);
  process
  begin
    a <= '0'; b <= '0'; wait for 10 ns;
    a <= '0'; b <= '1'; wait for 10 ns;
    a <= '1'; b <= '0'; wait for 10 ns;
    a <= '1'; b <= '1'; wait for 10 ns;
    wait;
  end process;
end sim;
