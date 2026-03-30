-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity MLP is 
	port(clk : in std_logic;
    	seg: out std_logic_vector(6 downto 0);
        an:out std_logic_vector(3 downto 0)
    );
end entity;

architecture structural of MLP is

component datapath is
	port( 
    	clk: in std_logic;
    	Rom_address: in std_logic_vector(15 downto 0);
    	Rom_re: in std_logic;
        Reg1_we,Reg2_we:in std_logic;
        mcntrl,mrwe: in std_logic;
        ram_we: in std_logic;
        ram_addr: in std_logic_vector(7 downto 0);
        mSel: in std_logic;
        rfwe: in std_logic;
        rfaddr:in std_logic_vector(3 downto 0);
       cathode:out std_logic_vector(6 downto 0)
    );
end component;

component control is
	port(
    	clk: in std_logic;
        Rom_address: out std_logic_vector(15 downto 0);
        Rom_re: out std_logic;
        Reg1_we,Reg2_we:out std_logic;
        mcntrl,mrwe:out std_logic;
        ram_we: out std_logic;
        ram_addr: out std_logic_vector(7 downto 0);
        mSel: out std_logic;
        rfwe: out std_logic;
        rfaddr:out std_logic_vector(3 downto 0);
        anode:out std_logic_vector(3 downto 0)
    );
end component;

signal Rom_address: std_logic_vector(15 downto 0);
signal Rom_re : std_logic;
signal Reg1_we,Reg2_we : std_logic;
signal mcntrl,mrwe: std_logic;
signal ram_we:std_logic;
signal ram_addr: std_logic_vector(7 downto 0);
signal mSel : std_logic;
signal rfwe: std_logic;
signal rfaddr: std_logic_vector(3 downto 0);
begin 

	dtpth: datapath port map (clk,Rom_address,Rom_re,Reg1_we,Reg2_we,mcntrl,mrwe,ram_we,ram_addr,mSel,rfwe,rfaddr,seg);
    cntrl : control port map (clk,Rom_address,Rom_re,Reg1_we,Reg2_we,mcntrl,mrwe,ram_we,ram_addr,mSel,rfwe,rfaddr,an);

end architecture;