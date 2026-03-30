-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity multiplier is 
port( in1: in std_logic_vector(15 downto 0);
	in2: in std_logic_vector(7 downto 0);
	outp: out std_logic_vector(15 downto 0)
);
end entity;

architecture behavioral of multiplier is
signal outph : std_logic_vector(23 downto 0);
begin
	outph <= std_logic_vector(signed(in1)*signed(in2));
    outp<=outph(15 downto 0);
end architecture;