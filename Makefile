GHDL ?= ghdl
QUARTUS_SH ?= quartus_sh
GHDL_FLAGS ?= --std=08 -fsynopsys
RTL := $(filter-out rtl/uP.vhd,$(wildcard rtl/*.vhd)) rtl/uP.vhd

.PHONY: analyze sim fpga clean

analyze:
	mkdir -p build/ghdl
	cd build/ghdl && $(GHDL) -a $(GHDL_FLAGS) $(addprefix ../../,$(RTL))

sim: analyze
	cd build/ghdl && $(GHDL) -a $(GHDL_FLAGS) ../../sim/interrupt_handler_tb.vhd
	cd build/ghdl && $(GHDL) -e $(GHDL_FLAGS) interrupt_handler_tb
	cd build/ghdl && $(GHDL) -r $(GHDL_FLAGS) interrupt_handler_tb --assert-level=error --vcd=interrupts.vcd

fpga:
	cd quartus && $(QUARTUS_SH) --flow compile uP

clean:
	rm -rf build
