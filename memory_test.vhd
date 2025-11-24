-- memory_test.vhd  —  Top de prueba del subsistema de memoria
-- Autor: Mariana Arturo Pabón
-- Descripción:
--   - Instancia 'memory' (ROM 00–7F, RAM 80–DF, OUT E0–EF, IN F0–FF).
--   - Muestra:
--       * HEX1:HEX0 = Address  (HEX1 nibble alto, HEX0 nibble bajo)
--       * HEX3:HEX2 = data_out (HEX3 nibble alto, HEX2 nibble bajo)
--   - Controles:
--       * RESET_SW : switch activo-alto (1 = reset). Se invierte para memoryreset (activo en '0').
--       * WRITE_SW : switch activo-alto (1 = escribir mientras esté en '1').
--   - Entradas:
--       * SW_ADDR[7:0] : dirección (activo-alto).
--       * SW_DATA[7:0] : dato (dip switch).
--
-- Nota:
--   - Si se vuelve a escribir en la MISMA dirección de RAM, el dato se sobrescribe.
--   - Escribir en OUT (E0–EF) no aparece en data_out; solo actualiza puertos.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memory_test is
  port (
    clock     : in  std_logic;                       -- CLOCK_50
    RESET_SW  : in  std_logic;                       -- 1 = reset (switch)
    WRITE_SW  : in  std_logic;                       -- 1 = write (switch)
    SW_ADDR   : in  std_logic_vector(7 downto 0);    -- dirección (activo-alto)
    SW_DATA   : in  std_logic_vector(7 downto 0);    -- dato desde DIP (ACTIVO-BAJO)
    HEX0, HEX1, HEX2, HEX3 : out std_logic_vector(6 downto 0)  -- displays activo-bajo
  );
end memory_test;

architecture arch_memory_test of memory_test is

  -- Componentes:
  component bcd7seg
    port(
      A : in  std_logic_vector(3 downto 0);          -- bajo
      B : in  std_logic_vector(3 downto 0);          -- alto
      Display_0 : out std_logic_vector(6 downto 0);  -- bajo
      Display_1 : out std_logic_vector(6 downto 0)   -- bajo
    );
  end component;

  component memory
    port (
      clock   : in  std_logic;
      reset   : in  std_logic;  -- ACTIVO EN '0'
      address : in  std_logic_vector(7 downto 0);
      data_in : in  std_logic_vector(7 downto 0);
      writen   : in  std_logic;

      -- Puertos de entrada (F0..FF) — los dejamos a '0'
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

      -- Puertos de salida (E0..EF) — no usados aquí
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
  end component;

  
  -- Señales internas:
  signal addr_s     : std_logic_vector(7 downto 0);
  signal data_in_s  : std_logic_vector(7 downto 0);
  signal data_out_s : std_logic_vector(7 downto 0);
  signal reset_mem  : std_logic;  -- a memory reset (activo en '0')
begin
  
  -- Adaptación de polaridades:
  addr_s     <= SW_ADDR;        -- dirección directo (activo-alto)
  data_in_s  <= not SW_DATA;    -- DIP ACTIVO-BAJO → invertimos para la RAM
  reset_mem  <= not RESET_SW;   -- switch activo-alto → reset activo-bajo

  -- Instancia del subsistema de memoria del libro
  mem_i : memory
    port map (
      clock   => clock,
      reset   => reset_mem,
      address => addr_s,
      data_in => data_in_s,
      writen   => WRITE_SW,      -- 1 = escribir (por nivel mientras esté en '1')

      -- Puertos de entrada no usados en este test
      port_in_00 => (others=>'0'), port_in_01 => (others=>'0'),
      port_in_02 => (others=>'0'), port_in_03 => (others=>'0'),
      port_in_04 => (others=>'0'), port_in_05 => (others=>'0'),
      port_in_06 => (others=>'0'), port_in_07 => (others=>'0'),
      port_in_08 => (others=>'0'), port_in_09 => (others=>'0'),
      port_in_0A => (others=>'0'), port_in_0B => (others=>'0'),
      port_in_0C => (others=>'0'), port_in_0D => (others=>'0'),
      port_in_0E => (others=>'0'), port_in_0F => (others=>'0'),

      data_out => data_out_s,

      -- Puertos de salida no conectados en este test
      port_out_00 => open, port_out_01 => open, port_out_02 => open, port_out_03 => open,
      port_out_04 => open, port_out_05 => open, port_out_06 => open, port_out_07 => open,
      port_out_08 => open, port_out_09 => open, port_out_0A => open, port_out_0B => open,
      port_out_0C => open, port_out_0D => open, port_out_0E => open, port_out_0F => open
    );

  
  -- Displays: Address -> HEX1:HEX0    data_out -> HEX3:HEX2
  disp_addr : bcd7seg
    port map (
      A => addr_s(3 downto 0),   -- HEX0: bajo de Address
      B => addr_s(7 downto 4),   -- HEX1: alto de Address
      Display_0 => HEX0,
      Display_1 => HEX1
    );

  disp_data : bcd7seg
    port map (
      A => data_out_s(3 downto 0), -- HEX2: bajo de data_out
      B => data_out_s(7 downto 4), -- HEX3: alto de data_out
      Display_0 => HEX2,
      Display_1 => HEX3
    );
end arch_memory_test;