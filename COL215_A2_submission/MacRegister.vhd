-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mreg is 
port( clk,we: in std_logic;
	inp: in std_logic_vector(15 downto 0);
	outp: out std_logic_vector(15 downto 0)
);
end entity;

architecture behavioral of mreg is
signal data: std_logic_vector(15 downto 0);
begin
	outp <= data;
    process(clk)
    	begin
        	if(rising_edge(clk) and we='1') then
            	data<=inp;
            end if;
    end process;
end architecture;