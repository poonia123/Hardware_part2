-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;

entity datapath is
	port( 
    	clk: in std_logic;
    	Rom_address: in std_logic_vector(15 downto 0);
    	Rom_re: in std_logic;
        Reg1_we,Reg2_we:in std_logic;
        mcntrl,mrwe: in std_logic;
        ram_we: in std_logic;
        ram_addr: in std_logic_vector(7 downto 0);
        mSel:in std_logic;
        rfwe: in std_logic;
        rfaddr:in std_logic_vector(3 downto 0);
        cathode:out std_logic_vector(6 downto 0)
    );
end entity;

architecture dp of datapath is
    
    component ROM_MEM is
        generic (
        ADDR_WIDTH : integer := 16;
        DATA_WIDTH : integer := 8;
        MEM_SIZE : integer := 65536;
        IMAGE_FILE_NAME : string :="imgdata_digit4.mif";
        WEIGHT_FILE_NAME:string:="weights_bias.mif"
        );
        port(
            address:in std_logic_vector(15 downto 0);
            clk,re: in std_logic;
            odata: out std_logic_vector(3 downto 0);
            DataOut: out std_logic_vector(7 downto 0)
        );
    end component;
    
    
    component reg is 
      port( clk,we : in std_logic;
           inp: in std_logic_vector(15 downto 0);
           outp: out std_logic_vector(15 downto 0)
          );
    end component;
    
    component MAC is 
        port (din1: std_logic_vector(15 downto 0);
            din2: std_logic_vector(7 downto 0);
            clk,cntrl,rwe: in std_logic;
            dout: out std_logic_vector(15 downto 0)
        );
    end component;
    
    component adder is 
      port( in1,in2: in std_logic_vector(15 downto 0);
          outp: out std_logic_vector(15 downto 0)
      );
    end component;
    
    component shifter is
        port(
            inp: in std_logic_vector(15 downto 0);
            outp:out std_logic_vector(15 downto 0)
        );
    end component;
    
    component comparator is
        port (
            inp: in std_logic_vector(15 downto 0);
            outp: out std_logic_vector(15 downto 0)
        );
    end component;
    
    component RAM is
        port(
            clk,we: in std_logic;
            dataIn : in std_logic_vector(15 downto 0);
            addr : in std_logic_vector(7 downto 0);
            dataOut: out std_logic_vector(15 downto 0)
        );
    end component;
    
    component regf is
        port(
            clk,we:in std_logic;
            inp: std_logic_vector(15 downto 0);
            addr:in std_logic_vector(3 downto 0);
            out0,out1,out2,out3,out4,out5,out6,out7,out8,out9: out std_logic_vector(15 downto 0)
        );
    end component;
    
    component chooser is 
        port(
            in0,in1,in2,in3,in4,in5,in6,in7,in8,in9: in std_logic_vector(15 downto 0);
            ouut: out std_logic_vector(3 downto 0)
        );
    end component;

	component sevSegDec is 
      port(
        input: in std_logic_vector(3 downto 0);
        output:out std_logic_vector(6 downto 0)
      );
     end component;

    signal Rom_out: std_logic_vector(7 downto 0);
    signal RegIn : std_logic_vector(15 downto 0);
    signal reg1_out : std_logic_vector(15 downto 0);
    signal reg2_out : std_logic_vector(15 downto 0);
    signal macOut: std_logic_vector(15 downto 0);
    signal addOut:std_logic_vector(15 downto 0);
    signal cmprOut: std_logic_vector(15 downto 0);
    signal shftrOut : std_logic_vector(15 downto 0);
    signal Ram_out: std_logic_vector(15 downto 0);
    signal Reg1In : std_logic_vector(15 downto 0);
    signal odata: std_logic_vector(3 downto 0);
    signal decoderIn : std_logic_vector(3 downto 0);
    signal out0,out1,out2,out3,out4,out5,out6,out7,out8,out9: std_logic_vector(15 downto 0);
    signal chosout:std_logic_vector(3 downto 0);
    
begin
	
    ROM: ROM_MEM port map(Rom_address,clk,ROM_re,odata,Rom_out);
    RegIn<= Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out(7)&Rom_out;
    Reg1: reg port map(clk,Reg1_we,Reg1In,reg1_out);
    Reg2: reg port map(clk,Reg2_we,RegIn,reg2_out);
    Reg1In <= RegIN when (mSel ='0') else Ram_out;
    MaaC: MAC port map (reg1_out,reg2_out(7 downto 0),clk,mcntrl,mrwe,macOut);
    add: adder port map (macOut,reg2_out,addOut);
    cmprtr: comparator port map (addOut,cmprOut);
    shftr: shifter port map (cmprOut,shftrOut);
    raam: Ram port map (clk,ram_we,shftrOut,ram_addr,Ram_out);
    decoderIn<=odata;
    rf: regf port map (clk,rfwe,shftrOut,rfaddr,out0,out1,out2,out3,out4,out5,out6,out7,out8,out9);
    choser: chooser port map (out0,out1,out2,out3,out4,out5,out6,out7,out8,out9,chosout);
    decoder: sevSegDec port map (decoderIn,cathode);
end architecture;