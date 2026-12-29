library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity interrupt_handler_tb is
end entity;

architecture test of interrupt_handler_tb is
    signal clk : std_logic := '0';
    signal irq : std_logic_vector(4 downto 0) := (others => '0');
    signal selected : std_logic;
    signal vector_pc : std_logic_vector(7 downto 0);
begin
    clk <= not clk after 5 ns;

    dut: entity work.InterruptHandler
        port map (
            clk => clk,
            INT0 => irq(0), INT1 => irq(1), INT2 => irq(2),
            INT3 => irq(3), INT4 => irq(4),
            selINT => selected, PC_out => vector_pc
        );

    process
        procedure check_irq (
            constant mask : std_logic_vector(4 downto 0);
            constant expected : natural
        ) is
        begin
            irq <= mask;
            wait until rising_edge(clk);
            wait for 1 ns;
            assert selected = '1' report "Interrupt not selected" severity failure;
            assert unsigned(vector_pc) = to_unsigned(expected, 8)
                report "Unexpected interrupt vector" severity failure;
        end procedure;
    begin
        check_irq("00001", 175);
        check_irq("00010", 193);
        check_irq("00100", 210);
        check_irq("01000", 225);
        check_irq("10000", 240);
        check_irq("11111", 175);
        check_irq("11010", 193);
        check_irq("10100", 210);
        check_irq("11000", 225);
        irq <= (others => '0');
        wait until rising_edge(clk);
        wait for 1 ns;
        assert selected = '0' report "Spurious interrupt" severity failure;
        report "Interrupt priority checks passed" severity note;
        std.env.stop;
        wait;
    end process;
end architecture;
