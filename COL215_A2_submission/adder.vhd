-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity adder is 
port( in1,in2: in std_logic_vector(15 downto 0);
	outp: out std_logic_vector(15 downto 0)
);
end entity;

architecture behavioral of adder is
begin
	outp <= std_logic_vector(signed(in1)+signed(in2));
end architecture;