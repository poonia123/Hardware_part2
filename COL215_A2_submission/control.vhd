-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity control is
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
end entity;

architecture cntrl of control is

	Type states is (begin,start_state,Read_image,Read_weight,Read_bias,write_in_RAM,Read_Layer2,Read_bias2,write_in_RAM2,endd);
    signal count: integer := 0;
    signal layer1:integer:=0;
    signal layer2:integer:=0;
    signal S : states :=begin;
    signal Rom_addr: std_logic_vector(15 downto 0):="0000000000000000";
    signal image_addr: std_logic_vector(15 downto 0):="0000000000000000";
    signal weight_addr : std_logic_vector(15 downto 0) := "0000010000000000";
    signal bias_addr: std_logic_vector(15 downto 0):= "1100101010000000";
    signal Raam_w_addr: std_logic_vector(7 downto 0):="00000000";
    signal Raam_r_addr: std_logic_vector(7 downto 0):="00000000";
    signal Raam_addr: std_logic_vector(7 downto 0);
    signal rf_address:std_logic_vector(3 downto 0);
begin
    Rom_re<='0' when(S=begin) else '1';
    Reg1_we<='1' when (S= Read_image or S=Read_Layer2) else '0';
    Reg2_we<='1' when (S=Read_weight or S=Read_bias or S=Read_Layer2 or S=Read_bias2) else '0';
    Rom_address<=Rom_addr;
    mcntrl<='1' when ((S=Read_image and count=1) or (S=Read_Layer2 and count=0)) else '0';
    mrwe<='1' when ((S=Read_image and count>0) or S=Read_bias or S=Read_Layer2) else '0';
    ram_we<='1' when (S=write_in_RAM) else '0';
    ram_addr<= Raam_addr;
    mSel<='0' when(layer1<64) else '1';
    rfwe<='1' when (S=write_in_RAM2) else '0';
    rfaddr<=std_logic_vector(to_unsigned(layer2,4));
    anode<="1110" when (S=endd) else "1111";
    process(clk)
    	begin
        if(falling_edge(clk)) then
          if(S = begin) then
          	  S<= start_state;
          elsif(S = start_state) then
          	  Rom_addr<=weight_addr;
              image_addr<=std_logic_vector(unsigned(image_addr)+"01");
              S<=Read_image;
          elsif(S=Read_image) then
              if(count=783) then
              	Rom_addr<=bias_addr;
                bias_addr<=std_logic_vector(unsigned(bias_addr)+"01");
              elsif(count<783) then
              	Rom_addr<=image_addr;
                weight_addr<=std_logic_vector(unsigned(weight_addr)+"01");
              end if;
              S<=Read_weight;
          elsif(S=Read_weight) then
              if(count<783) then
                  Rom_addr<=weight_addr;
                  image_addr<=std_logic_vector(unsigned(image_addr)+"01");
                  S<=Read_image;
                  count<=count+1;
              elsif(count=783) then
                  S<=Read_bias;
                  count<=count+1;
              end if;
          elsif(S=Read_bias) then
          		S<=write_in_RAM;
                count<=0;
                image_addr<="0000000000000000";
                Raam_addr<=Raam_w_addr;
                Raam_w_addr<=std_logic_vector(unsigned(Raam_w_addr)+"01");
          elsif(S=write_in_RAM) then
          		if(layer1<63) then
                  S<=start_state;
                  Rom_addr<="0000000000000000";
                  layer1<=layer1+1;
                elsif(layer1=63) then
                	layer1<=layer1+1;
                    Raam_addr<=Raam_r_addr;
                    Raam_r_addr<=std_logic_vector(unsigned(Raam_r_addr)+"01");
                    S<=Read_Layer2;
                end if;
          elsif(S=Read_Layer2) then
          	if(count<63) then
            	count<=count+1;
                Raam_addr<=Raam_r_addr;
                Raam_r_addr<=std_logic_vector(unsigned(Raam_r_addr)+"01");
                Rom_addr<=weight_addr;
                weight_addr<=std_logic_vector(unsigned(weight_addr)+"01");
            elsif(count=63) then
            	count<=count+1;
                S<=Read_bias2;
                weight_addr<=std_logic_vector(unsigned(weight_addr)+"01");
                Rom_addr<=bias_addr;
                bias_addr<=std_logic_vector(unsigned(bias_addr)+"01");
            end if;
          elsif(S=Read_bias2) then
          	S<=write_in_RAM2;
            count<=0;
            Raam_r_addr<="00000000";
            Raam_addr<=Raam_w_addr;
            Raam_w_addr<=std_logic_vector(unsigned(Raam_w_addr)+"01");
          elsif (S=write_in_RAM2) then
          	if(layer2<9) then
            	S<=Read_Layer2;
                layer2<=layer2+1;
                Raam_addr<=Raam_r_addr;
                Raam_r_addr<=std_logic_vector(unsigned(Raam_r_addr)+"01");
             elsif(layer2=9) then
             	layer2<=layer2+1;
                S<=endd;
             end if;
          elsif(S=endd) then
          	S<=endd;
          end if;
        end if;
    end process;
        
    
end architecture;