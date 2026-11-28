# Top-level entry points. Run from the repo root with the venv active.
#   make toolcheck   - prove the toolchain works (sim on Icarus + Verilator, formal)
#   make test        - run the cocotb regression in tb/
#   make formal      - run every .sby proof in formal/
#   make lint        - Verilator lint on rtl/
#   make clean
SIM ?= icarus

.PHONY: toolcheck test formal lint clean

toolcheck:
	$(MAKE) -C toolcheck SIM=icarus
	rm -rf toolcheck/sim_build toolcheck/results.xml
	$(MAKE) -C toolcheck SIM=verilator
	cd toolcheck && sby -f counter.sby
	@echo "=== TOOLCHECK PASSED ==="

test:
	$(MAKE) -C tb SIM=$(SIM)

formal:
	@if ls formal/*.sby >/dev/null 2>&1; then \
		for f in formal/*.sby; do (cd formal && sby -f $$(basename $$f)) || exit 1; done; \
	else echo "No .sby files in formal/ yet"; fi

lint:
	@if ls rtl/*.sv >/dev/null 2>&1; then \
		verilator --lint-only -Wall -Irtl rtl/*.sv; \
	else echo "No RTL in rtl/ yet"; fi

clean:
	rm -rf toolcheck/sim_build toolcheck/results.xml toolcheck/counter
	rm -rf tb/sim_build tb/results.xml formal/*/
