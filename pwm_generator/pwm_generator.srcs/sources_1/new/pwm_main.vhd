library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pwm_main is
Port (clk, reset : in std_logic;
      duty_cycle : in unsigned(7 downto 0);
      pwm_out : out std_logic
      );
end pwm_main;

architecture Behavioral of pwm_main is
signal count_pwm : unsigned (7 downto 0) := (others => '0');
begin
    process (clk, reset)
    begin 
        if reset = '1' then 
            count_pwm <= (others => '0');
        elsif rising_edge(clk) then
            count_pwm <= count_pwm + 1;
        end if;
     end process;
        
     pwm_out <= '1' when count_pwm < duty_cycle else '0';
end Behavioral;
