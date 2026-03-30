-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;

entity sevSegDec is 
port(
	input: in std_logic_vector(3 downto 0);
    output:out std_logic_vector(6 downto 0)
);
end sevSegDec;

architecture behavioral of sevSegDec is
begin
	--output(6 downto 0) = ABCDEFG  output(6)=CA....output(0)=CG
	output(6)<= not((not(input(3)) and input(1)) or (not(input(3)) and input(2) and input(0)) or (not(input(3)) and not(input(2)) and not(input(0))) or (input(3) and not(input(2)) and not(input(1))));
    
    output(5)<= not((not(input(3)) and not(input(2))) or (not(input(2)) and not(input(1))) or (not(input(3)) and input(1) and input(0)) or (not(input(3)) and not(input(1)) and not(input(0))));
    
    output(4)<= not((not(input(3)) and input(2)) or (not(input(2)) and not(input(1))) or (not(input(3)) and not(input(2)) and input(0)));
    
    output(3)<= not((not(input(3)) and not(input(2)) and input(1)) or (not(input(3)) and input(1) and not(input(0))) or (not(input(2)) and not(input(1)) and not(input(0))) or (input(3) and not(input(2)) and not(input(1))) or (not(input(3)) and input(2) and not(input(1)) and input(0)));
    
    output(2)<= not((not(input(3)) and input(1) and not(input(0))) or (not(input(2)) and not(input(1)) and not(input(0))));
    
    output(1) <= not((not(input(3)) and input(2) and not(input(1))) or (not(input(3)) and input(2) and not(input(0))) or (input(3) and not(input(2)) and not(input(1))) or (not(input(2)) and not(input(1)) and not(input(0))));
    
    output(0) <= not(( not(input(3)) and input(2) and not(input(1)) ) or ( not(input(3)) and input(1) and not(input(0)) ) or ( input(3) and not(input(2)) and not(input(1)) ) or (not(input(3)) and not(input(2)) and input(1) ));
    
end architecture;