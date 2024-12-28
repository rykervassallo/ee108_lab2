FILES = src/design/float_add.v \
	src/design/big_number_first.v \
	src/design/shifter.v \
	src/design/adder.v \
	src/sim/float_add_tb.v \
	src/sim/big_number_first_tb.v \
	src/sim/shifter_tb.v \
	src/sim/adder_tb.v \
	src/lab2.xdc \
	lab2.runs/impl_1/lab2_top.bit \
	lab2.runs/impl_1/lab2_top_timing_summary_routed.rpt \
	lab2.runs/synth_1/lab2_top.vds

init:
	@vivado -nolog -nojournal -notrace -mode batch -source init_project.tcl
	@echo "Finished initalizing lab. Run vivado on the generated .xpr file to open the project."

submit:
	@rm -f lab2_submission.zip
	@zip -j lab2_submission.zip $(FILES)
	@echo "Generated lab2_submission.zip. If there are any errors, please check if all of your files are in the right places. Congrats on finishing!"
