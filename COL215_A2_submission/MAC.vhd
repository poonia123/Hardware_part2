-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity MAC is 
port (din1: std_logic_vector(15 downto 0);
	din2: std_logic_vector(7 downto 0);
	clk,cntrl,rwe: in std_logic;
    dout: out std_logic_vector(15 downto 0)
);
end entity;

architecture structural of MAC is

	component multiplier is 
        port( in1: in std_logic_vector(15 downto 0);
            in2: in std_logic_vector(7 downto 0);
            outp: out std_logic_vector(15 downto 0)
        );
    end component;
    
    component adder is 
      port( in1,in2: in std_logic_vector(15 downto 0);
          outp: out std_logic_vector(15 downto 0)
      );
    end component;
    
    component mreg is 
    port( clk,we : in std_logic;
        inp: in std_logic_vector(15 downto 0);
        outp: out std_logic_vector(15 downto 0)
    );
    end component;
    
    signal mulout: std_logic_vector(15 downto 0);
    signal addout : std_logic_vector(15 downto 0);
    signal regin : std_logic_vector(15 downto 0);
    signal regout: std_logic_vector(15 downto 0);
	begin
    	Mul: multiplier port map (din1,din2,mulout);
        add: adder port map(mulout,regout,addout);
        registe : mreg port map(clk,rwe,regin,regout);
        regin<= addout when(cntrl='0') else mulout;
        dout<=regout;
end architecture;