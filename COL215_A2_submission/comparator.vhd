library IEEE;
use IEEE.std_logic_1164.all;

entity comparator is
	port (
    	inp: in std_logic_vector(15 downto 0);
        outp: out std_logic_vector(15 downto 0)
    );
end entity;

architecture behavioral of comparator is
	begin
    	outp<= "0000000000000000" when (inp(15)='1') else inp;
end architecture;