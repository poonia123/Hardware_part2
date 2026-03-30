-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;

entity shifter is
	port(
    	inp: in std_logic_vector(15 downto 0);
        outp:out std_logic_vector(15 downto 0)
    );
end entity;

architecture behavioral of shifter is
	begin 
		outp<=inp(15)&inp(15)&inp(15)&inp(15)&inp(15)&inp(15 downto 5);
end architecture;