library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pwm_gen_tb is
end pwm_gen_tb;

architecture Behavioral of pwm_gen_tb is
signal clk : std_logic := '0';
signal reset : std_logic := '0';
signal duty_cycle : unsigned (7 downto 0) := (others => '0');
signal pwm_out : std_logic := '0';

component pwm_main
Port(clk : in std_logic;
     reset : in std_logic;
     duty_cycle : in unsigned(7 downto 0);
     pwm_out : out std_logic 
     );
end component;

begin

uut : pwm_main
    port map(
        clk => clk,
        reset => reset,
        duty_cycle => duty_cycle,
        pwm_out => pwm_out
        );
        
clock_process : process
begin
    clk <= '0';
    wait for 10 ns;
    
    clk <= '1';
    wait for 10 ns;
 end process;
    
stim_process : process
begin
    reset <= '1';
    wait for 20 ns;
    reset <= '0';
    
    -- set duty cycle ke 25%
    duty_cycle <= TO_UNSIGNED(64, 8); --25% dari 255
    wait for 5120 ns;
    
    -- set duty cycle ke 50% 
    duty_cycle <= TO_UNSIGNED(128, 8); -- 50% dari 255
    wait for 5120 ns;
    
    -- set duty cycle ke 75%
    duty_cycle <= TO_UNSIGNED(192, 8); -- 75% dari 255
    wait for 5120 ns;
    
    wait;
  end process;
end Behavioral;
