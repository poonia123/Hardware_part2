-- Code your design here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use IEEE.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;
use std.textio.all;

entity ROM_MEM is
    generic (
    ADDR_WIDTH : integer := 16;
    DATA_WIDTH : integer := 8;
    MEM_SIZE : integer := 65536;
    IMAGE_FILE_NAME : string :="imgdata_digit2.mif";
    WEIGHT_FILE_NAME:string:="weights_bias.mif"
    );
    port(
    	address:in std_logic_vector(15 downto 0);
        clk,re: in std_logic;
        odata: out std_logic_vector(3 downto 0);
        DataOut: out std_logic_vector(7 downto 0)
    );
end ROM_MEM;

architecture Behavioral of ROM_MEM is  
      TYPE mem_type IS ARRAY(0 TO MEM_SIZE) OF std_logic_vector((DATA_WIDTH-1) DOWNTO 0);
      
      impure function init_mem(mif_file_name_image : in string;mif_file_name_weights: in string) return mem_type is
          file mif_file_image : text open read_mode is mif_file_name_image;
          variable mif_line_image : line;
          variable temp_bv_image : bit_vector(DATA_WIDTH-1 downto 0);
          
          file mif_file_weights : text open read_mode is mif_file_name_weights;
          variable mif_line_weights : line;
          variable temp_bv_weights: bit_vector(DATA_WIDTH-1 downto 0);
          
          variable temp_mem : mem_type;
          
      begin
          for i in 0 to 783 loop
              readline(mif_file_image, mif_line_image);
              read(mif_line_image, temp_bv_image);
              temp_mem(i) := to_stdlogicvector(temp_bv_image);
          end loop;
          
          for i in 1024 to 5023 loop
          		readline(mif_file_weights,mif_line_weights);
                read(mif_line_weights,temp_bv_weights);
                temp_mem(i) := to_stdlogicvector(temp_bv_weights);
          end loop;
        return temp_mem;
      end function;
      
      signal rom_block: mem_type := init_mem(IMAGE_FILE_NAME,WEIGHT_FILE_NAME);
      
      signal readAddress: integer range 0 to 65535;
      signal outData: std_logic_vector(7 downto 0);
      signal readData: std_logic_vector(7 downto 0);
  begin
  		outData<=CONV_STD_LOGIC_VECTOR(character'pos(image_file_name(14))-48,8);
        oData<=outData(3 downto 0);
  		readAddress<=conv_integer(Address);
   	 	DataOut<=readData;
        process(clk)
        	begin
                if(rising_edge(clk) and re='1') then
                    readData<=rom_block(readAddress);
                    --report "address "&integer'Image(readAddress);
                end if;
        end process;
end Behavioral;