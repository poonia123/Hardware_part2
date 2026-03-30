-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.std_logic_unsigned.all;

entity RAM is
	port(
    	clk,we: in std_logic;
        dataIn : in std_logic_vector(15 downto 0);
        addr : in std_logic_vector(7 downto 0);
        dataOut: out std_logic_vector(15 downto 0)
    );
end entity;

architecture behavioral of RAM is

Type Mem is array(127 downto 0) of std_logic_vector(15 downto 0);

signal Ram_block: Mem;
signal Address: integer range 0 to 127;
signal DataO : std_logic_vector(15 downto 0);
begin
	Address<=to_integer(unsigned(addr));
    dataOut<=Ram_block(Address);
    process(clk)
    	begin
        	if(rising_edge(clk)) then
                if(we='1') then
                	Ram_block(Address)<=dataIn;
                    --report "ram_address" & integer'Image(Address);
                    --report "data"&std_logic_vector'Image(dataIn);
                end if;
            end if;
    end process;

end architecture;