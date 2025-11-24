--  rw_96x8_sync.vhd
--  Data RAM de 96 x 8 bits (direcciones lógicas x"80" .. x"DF")
--  Lectura y escritura SINCRÓNICAS (salida registrada).
--  Cada acceso queda habilitado sólo si la dirección está en el rango de datos,
--  como especifica el sistema de memoria del capítulo 13.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rw_96x8_sync is
  port (
    clock    : in  std_logic;                       -- reloj del sistema
    address  : in  std_logic_vector(7 downto 0);    -- dirección global (CPU -> memoria)
    data_in  : in  std_logic_vector(7 downto 0);    -- dato a escribir (desde CPU)
    writen    : in  std_logic;                      -- '1' = ciclo de escritura
    data_out : out std_logic_vector(7 downto 0)     -- dato leído (hacia CPU)
  );
end rw_96x8_sync;

architecture arch_rw_96x8_sync of rw_96x8_sync is
  
  -- 1) Ventana de direcciones de DATA RAM: x"80" (128) .. x"DF" (223) = 96 bytes
  --    Mapeamos la dirección global a un índice 0..95 restando x"80".
 
  constant BASE_ADDR : integer := 16#80#;  -- 128
  constant TOP_ADDR  : integer := 16#DF#;  -- 223

  -- Memoria física 96 x 8 (índices 0..95)
  type ram_type is array (0 to (TOP_ADDR-BASE_ADDR)) of std_logic_vector(7 downto 0);
  signal ram : ram_type := (others => (others => '0'));

  -- Habilitación por rango + índice interno
  signal en  : std_logic;
  signal idx : integer range 0 to (TOP_ADDR-BASE_ADDR);
begin
  en  <= '1' when (to_integer(unsigned(address)) >= BASE_ADDR) and
                 (to_integer(unsigned(address)) <= TOP_ADDR) else '0';
  -- Para evitar warnings cuando 'en' = '0', forzamos un índice válido
  idx <= to_integer(unsigned(address)) - BASE_ADDR when en = '1' else 0;

  
  -- 2) Acceso SINCRÓNICO:
  --    - En flanco de subida: si 'en'=1 y 'write'=1, se escribe ram(idx) <= data_in
  --    - En el MISMO flanco se registra data_out con ram(idx) (lectura sincrónica)
  --    Fuera de rango, la RAM no altera contenido y data_out conserva su valor.
  
  process (clock)
  begin
    if rising_edge(clock) then
      if en = '1' then
        if writen = '1' then
          ram(idx) <= data_in;
        end if;
        data_out <= ram(idx);
      end if;
      -- Si 'en'='0', no hacemos nada: mantiene data_out anterior.
    end if;
  end process;
end arch_rw_96x8_sync;