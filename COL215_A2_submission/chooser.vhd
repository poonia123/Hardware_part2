-- Code your testbench here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity chooser is 
	port(
    	in0,in1,in2,in3,in4,in5,in6,in7,in8,in9: in std_logic_vector(15 downto 0);
        ouut: out std_logic_vector(3 downto 0)
    );
end entity;

architecture beh of chooser is
	signal max01,max23,max45,max67,max89:std_logic_vector(15 downto 0);
    signal max0123,max4567:std_logic_vector(15 downto 0);
    signal max456789:std_logic_vector(15 downto 0);
    signal d,d01,d23,d45,d67,d89,d0123,d4567,d456789: integer range 0 to 9; 
	begin
    	max01<= in0 when(unsigned(in0)>unsigned(in1)) else in1;
        d01<= 0 when(unsigned(in0)>unsigned(in1)) else 1;
        max23<= in2 when(unsigned(in2)>unsigned(in3)) else in3;
        d23<= 2 when(unsigned(in2)>unsigned(in3)) else 3;
        max45<= in4 when(unsigned(in4)>unsigned(in5)) else in5;
        d45<= 4 when(unsigned(in4)>unsigned(in5)) else 5;
        max67<= in6 when(unsigned(in6)>unsigned(in7)) else in7;
        d67<= 6 when(unsigned(in6)>unsigned(in7)) else 7;
        max89<= in8 when(unsigned(in8)>unsigned(in9)) else in9;
        d89<= 8 when(unsigned(in8)>unsigned(in9)) else 9;
        max0123<= max01 when(unsigned(max01)>unsigned(max23))else max23;
    	d0123<= d01 when(unsigned(max01)>unsigned(max23))else d23;
        max4567<= max45 when(unsigned(max45)>unsigned(max67))else max67;
    	d4567<= d45 when(unsigned(max45)>unsigned(max67))else d67;
        max456789<=max4567 when(unsigned(max4567)>unsigned(max89))else max89;
        d456789<=d4567 when(unsigned(max4567)>unsigned(max89))else d89;
        d<=d456789 when(unsigned(max456789)>unsigned(max0123))else d0123;
        ouut<=std_logic_vector(to_unsigned(d,4));
end architecture;