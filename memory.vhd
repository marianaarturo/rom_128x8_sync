--  memory.vhd  (Sistema de memoria)
--  ROM 128x8  : x"00" .. x"7F"
--  RAM 96x8   : x"80" .. x"DF"
--  OUT PORTS  : x"E0" .. x"EF"  -> componente ports_out_16
--  IN  PORTS  : x"F0" .. x"FF"  -> multiplexados a data_out

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memory is
  port (
    clock   : in  std_logic;
    reset   : in  std_logic; -- activo en '0'
    address : in  std_logic_vector(7 downto 0);
    data_in : in  std_logic_vector(7 downto 0);
    writen   : in  std_logic;

    -- 16 puertos de entrada
    port_in_00 : in  std_logic_vector(7 downto 0);
    port_in_01 : in  std_logic_vector(7 downto 0);
    port_in_02 : in  std_logic_vector(7 downto 0);
    port_in_03 : in  std_logic_vector(7 downto 0);
    port_in_04 : in  std_logic_vector(7 downto 0);
    port_in_05 : in  std_logic_vector(7 downto 0);
    port_in_06 : in  std_logic_vector(7 downto 0);
    port_in_07 : in  std_logic_vector(7 downto 0);
    port_in_08 : in  std_logic_vector(7 downto 0);
    port_in_09 : in  std_logic_vector(7 downto 0);
    port_in_0A : in  std_logic_vector(7 downto 0);
    port_in_0B : in  std_logic_vector(7 downto 0);
    port_in_0C : in  std_logic_vector(7 downto 0);
    port_in_0D : in  std_logic_vector(7 downto 0);
    port_in_0E : in  std_logic_vector(7 downto 0);
    port_in_0F : in  std_logic_vector(7 downto 0);

    data_out : out std_logic_vector(7 downto 0);

    -- 16 puertos de salida
    port_out_00 : out std_logic_vector(7 downto 0);
    port_out_01 : out std_logic_vector(7 downto 0);
    port_out_02 : out std_logic_vector(7 downto 0);
    port_out_03 : out std_logic_vector(7 downto 0);
    port_out_04 : out std_logic_vector(7 downto 0);
    port_out_05 : out std_logic_vector(7 downto 0);
    port_out_06 : out std_logic_vector(7 downto 0);
    port_out_07 : out std_logic_vector(7 downto 0);
    port_out_08 : out std_logic_vector(7 downto 0);
    port_out_09 : out std_logic_vector(7 downto 0);
    port_out_0A : out std_logic_vector(7 downto 0);
    port_out_0B : out std_logic_vector(7 downto 0);
    port_out_0C : out std_logic_vector(7 downto 0);
    port_out_0D : out std_logic_vector(7 downto 0);
    port_out_0E : out std_logic_vector(7 downto 0);
    port_out_0F : out std_logic_vector(7 downto 0)
  );
end memory;

architecture arch_memory of memory is
  
  -- Declaración de componentes
 
  component rom_128x8_sync
    port ( clock   : in  std_logic;
           address : in  std_logic_vector(7 downto 0);
           data_out: out std_logic_vector(7 downto 0) );
  end component;

  component rw_96x8_sync
    port ( clock   : in  std_logic;
           address : in  std_logic_vector(7 downto 0);
           data_in : in  std_logic_vector(7 downto 0);
           writen  : in  std_logic;
           data_out: out std_logic_vector(7 downto 0) );
  end component;

  component ports_out_16
    port ( clock   : in  std_logic;
           reset   : in  std_logic;
           address : in  std_logic_vector(7 downto 0);
           data_in : in  std_logic_vector(7 downto 0);
           writen  : in  std_logic;
           port_out_00 : out std_logic_vector(7 downto 0);
           port_out_01 : out std_logic_vector(7 downto 0);
           port_out_02 : out std_logic_vector(7 downto 0);
           port_out_03 : out std_logic_vector(7 downto 0);
           port_out_04 : out std_logic_vector(7 downto 0);
           port_out_05 : out std_logic_vector(7 downto 0);
           port_out_06 : out std_logic_vector(7 downto 0);
           port_out_07 : out std_logic_vector(7 downto 0);
           port_out_08 : out std_logic_vector(7 downto 0);
           port_out_09 : out std_logic_vector(7 downto 0);
           port_out_0A : out std_logic_vector(7 downto 0);
           port_out_0B : out std_logic_vector(7 downto 0);
           port_out_0C : out std_logic_vector(7 downto 0);
           port_out_0D : out std_logic_vector(7 downto 0);
           port_out_0E : out std_logic_vector(7 downto 0);
           port_out_0F : out std_logic_vector(7 downto 0) );
  end component;

  -- Señales de interconexión
  signal rom_data_out : std_logic_vector(7 downto 0);
  signal rw_data_out  : std_logic_vector(7 downto 0);
begin
  
  -- Instancias
  
  u_rom : rom_128x8_sync
    port map (
      clock    => clock,
      address  => address,
      data_out => rom_data_out
    );

  u_ram : rw_96x8_sync
    port map (
      clock    => clock,
      address  => address,
      data_in  => data_in,
      writen    => writen,
      data_out => rw_data_out
    );

  u_ports : ports_out_16
    port map (
      clock   => clock,
      reset   => reset,
      address => address,
      data_in => data_in,
      writen  => writen,

      port_out_00 => port_out_00, port_out_01 => port_out_01,
      port_out_02 => port_out_02, port_out_03 => port_out_03,
      port_out_04 => port_out_04, port_out_05 => port_out_05,
      port_out_06 => port_out_06, port_out_07 => port_out_07,
      port_out_08 => port_out_08, port_out_09 => port_out_09,
      port_out_0A => port_out_0A, port_out_0B => port_out_0B,
      port_out_0C => port_out_0C, port_out_0D => port_out_0D,
      port_out_0E => port_out_0E, port_out_0F => port_out_0F
    );

	 
  -- MUX combinacional de data_out (ROM / RAM / IN ports)
  
  mux_do : process (address, rom_data_out, rw_data_out,
                    port_in_00, port_in_01, port_in_02, port_in_03,
                    port_in_04, port_in_05, port_in_06, port_in_07,
                    port_in_08, port_in_09, port_in_0A, port_in_0B,
                    port_in_0C, port_in_0D, port_in_0E, port_in_0F)
    variable a : integer;
  begin
    a := to_integer(unsigned(address));
    if    (a >= 0   and a <= 127) then
      data_out <= rom_data_out;            -- Programa
    elsif (a >= 128 and a <= 223) then
      data_out <= rw_data_out;             -- Datos
    elsif (a >= 240 and a <= 255) then     -- Entradas
      case address is
        when x"F0" => data_out <= port_in_00;
        when x"F1" => data_out <= port_in_01;
        when x"F2" => data_out <= port_in_02;
        when x"F3" => data_out <= port_in_03;
        when x"F4" => data_out <= port_in_04;
        when x"F5" => data_out <= port_in_05;
        when x"F6" => data_out <= port_in_06;
        when x"F7" => data_out <= port_in_07;
        when x"F8" => data_out <= port_in_08;
        when x"F9" => data_out <= port_in_09;
        when x"FA" => data_out <= port_in_0A;
        when x"FB" => data_out <= port_in_0B;
        when x"FC" => data_out <= port_in_0C;
        when x"FD" => data_out <= port_in_0D;
        when x"FE" => data_out <= port_in_0E;
        when x"FF" => data_out <= port_in_0F;
        when others => data_out <= (others=>'0');
      end case;
    else
      data_out <= (others=>'0');
    end if;
  end process;
end arch_memory;