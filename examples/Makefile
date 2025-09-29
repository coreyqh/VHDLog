
VHDLOG=../bin/vhdlog # TODO: remove once added to path, to check that the script has been added to path correctly

commandline:
	$(VHDLOG) -f -v --sv-files two_counters.sv --vhdl-files vhdlAdder.vhd --top-module two_counters --workdir work --vhdl-std 08 vhdlAdder


clean:
	rm -rf work
