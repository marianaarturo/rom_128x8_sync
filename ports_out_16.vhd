--  ports_out_16.vhd
--  Bloque de 16 puertos de salida mapeados en x"E0" .. x"EF"
--  - Un registro de 8 bits por puerto
--  - Reset activo en '0'
--  - Carga en flanco cuando (address = dir_puerto AND write = '1')

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ports_out_16 is
  port (
    clock   : in  std_logic;
    reset   : in  std_logic;  -- activo en '0'
    address : in  std_logic_vector(7 downto 0);
    data_in : in  std_logic_vector(7 downto 0);
    writen   : in  std_logic;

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
end entity;

architecture arch_ports_out_16 of ports_out_16 is
  -- Registros internos
  signal r00,r01,r02,r03,r04,r05,r06,r07 : std_logic_vector(7 downto 0);
  signal r08,r09,r0A,r0B,r0C,r0D,r0E,r0F : std_logic_vector(7 downto 0);
begin
  
  -- Un proceso POR puerto
  p00: process (clock, reset) begin
    if reset='0' then r00 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E0" and writen='1' then r00 <= data_in; end if;
    end if;
  end process;

  p01: process (clock, reset) begin
    if reset='0' then r01 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E1" and writen='1' then r01 <= data_in; end if;
    end if;
  end process;

  p02: process (clock, reset) begin
    if reset='0' then r02 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E2" and writen='1' then r02 <= data_in; end if;
    end if;
  end process;

  p03: process (clock, reset) begin
    if reset='0' then r03 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E3" and writen='1' then r03 <= data_in; end if;
    end if;
  end process;

  p04: process (clock, reset) begin
    if reset='0' then r04 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E4" and writen='1' then r04 <= data_in; end if;
    end if;
  end process;

  p05: process (clock, reset) begin
    if reset='0' then r05 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E5" and writen='1' then r05 <= data_in; end if;
    end if;
  end process;

  p06: process (clock, reset) begin
    if reset='0' then r06 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E6" and writen='1' then r06 <= data_in; end if;
    end if;
  end process;

  p07: process (clock, reset) begin
    if reset='0' then r07 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E7" and writen='1' then r07 <= data_in; end if;
    end if;
  end process;

  p08: process (clock, reset) begin
    if reset='0' then r08 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E8" and writen='1' then r08 <= data_in; end if;
    end if;
  end process;

  p09: process (clock, reset) begin
    if reset='0' then r09 <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"E9" and writen='1' then r09 <= data_in; end if;
    end if;
  end process;

  p0A: process (clock, reset) begin
    if reset='0' then r0A <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"EA" and writen='1' then r0A <= data_in; end if;
    end if;
  end process;

  p0B: process (clock, reset) begin
    if reset='0' then r0B <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"EB" and writen='1' then r0B <= data_in; end if;
    end if;
  end process;

  p0C: process (clock, reset) begin
    if reset='0' then r0C <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"EC" and writen='1' then r0C <= data_in; end if;
    end if;
  end process;

  p0D: process (clock, reset) begin
    if reset='0' then r0D <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"ED" and writen='1' then r0D <= data_in; end if;
    end if;
  end process;

  p0E: process (clock, reset) begin
    if reset='0' then r0E <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"EE" and writen='1' then r0E <= data_in; end if;
    end if;
  end process;

  p0F: process (clock, reset) begin
    if reset='0' then r0F <= (others=>'0');
    elsif rising_edge(clock) then
      if address=x"EF" and writen='1' then r0F <= data_in; end if;
    end if;
  end process;

  -- Conexiones a las salidas del componente
  port_out_00 <= r00; port_out_01 <= r01; port_out_02 <= r02; port_out_03 <= r03;
  port_out_04 <= r04; port_out_05 <= r05; port_out_06 <= r06; port_out_07 <= r07;
  port_out_08 <= r08; port_out_09 <= r09; port_out_0A <= r0A; port_out_0B <= r0B;
  port_out_0C <= r0C; port_out_0D <= r0D; port_out_0E <= r0E; port_out_0F <= r0F;
end architecture;