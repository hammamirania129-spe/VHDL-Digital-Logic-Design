library ieee;
use ieee.std_logic_1164.all;
entity portes is
  port (a, b : in std_logic;
        s_not, s_or, s_and, s_nor, s_nand, s_xor, s_xnor : out std_logic);
end portes;
architecture arch of portes is
begin
  s_not <= not a;
  s_or <= a or b;
  s_and <= a and b;
  s_nor <= a nor b;
  s_nand <= a nand b;
  s_xor <= a xor b;
  s_xnor <= a xnor b;
end arch;
