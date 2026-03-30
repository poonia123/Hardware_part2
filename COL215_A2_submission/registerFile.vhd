-- Code your testbench here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
entity regf is
	port(
    	clk,we:in std_logic;
        inp: std_logic_vector(15 downto 0);
        addr:in std_logic_vector(3 downto 0);
        out0,out1,out2,out3,out4,out5,out6,out7,out8,out9: out std_logic_vector(15 downto 0)
    );
end entity;

architecture beh of regf is
Type rfile is array(9 downto 0) of std_logic_vector(15 downto 0);
signal rf : rfile;
signal address: integer range 0 to 15;
begin
    out0<=rf(0);
    out1<=rf(1);
    out2<=rf(2);
    out3<=rf(3);
    out4<=rf(4);
    out5<=rf(5);
    out6<=rf(6);
    out7<=rf(7);
    out8<=rf(8);
    out9<=rf(9);
	address<=to_integer(unsigned(addr));
    process(clk)
    	begin
        if(rising_edge(clk) and we='1')then
        	if(address<10) then
            	rf(address)<=inp;
            end if;
        end if;

    end process;

end architecture;