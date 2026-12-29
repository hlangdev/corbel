HLC ?= $(shell command -v hlc 2>/dev/null || echo $(HOME)/.local/bin/hlc)
HVC ?= $(shell command -v hvc 2>/dev/null || echo $(HOME)/.local/bin/hvc)
BUILD_DIR ?= build
BACKEND_FLAGS ?= --backend c

.PHONY: all test hv-verify probe-amdgpu clean

all: test

test:
	$(HLC) test $(BACKEND_FLAGS) -I src tests/abi_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/pass_list_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/corbel_ir_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/rdna3_isa_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/sw_raster_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/tex_format_test.hln

hv-verify:
	mkdir -p $(BUILD_DIR)/verify $(BUILD_DIR)/verify_tampered
	$(HLC) $(BACKEND_FLAGS) -O2 --no-gc -I src tools/gen_verify_fixtures.hln -o $(BUILD_DIR)/gen-verify-fixtures
	./$(BUILD_DIR)/gen-verify-fixtures
	$(HVC) check --policy=strict -I src tools/corbel_verify.hlv
	$(HVC) build --backend=c11 --policy=strict -I src tools/corbel_verify.hlv -o $(BUILD_DIR)/corbel-verify
	./$(BUILD_DIR)/corbel-verify
	cp $(BUILD_DIR)/verify_tampered/tampered_compute.cbir $(BUILD_DIR)/verify/bad_tmp.cbir
	if ./$(BUILD_DIR)/corbel-verify >/dev/null 2>&1; then rm -f $(BUILD_DIR)/verify/bad_tmp.cbir; exit 1; fi
	rm -f $(BUILD_DIR)/verify/bad_tmp.cbir
	cp $(BUILD_DIR)/verify_tampered/tampered_frame.crbl $(BUILD_DIR)/verify/bad_tmp.crbl
	if ./$(BUILD_DIR)/corbel-verify >/dev/null 2>&1; then rm -f $(BUILD_DIR)/verify/bad_tmp.crbl; exit 1; fi
	rm -f $(BUILD_DIR)/verify/bad_tmp.crbl
	$(HVC) build-guest tools/corbel_guest_gate.hlv -o $(BUILD_DIR)/corbel_guest_gate.hvgm
	$(HVC) inspect-guest $(BUILD_DIR)/corbel_guest_gate.hvgm
	@echo "OK   HV rejected both tampered .cbir and .crbl fixtures"

probe-amdgpu:
	mkdir -p $(BUILD_DIR)
	$(HLC) $(BACKEND_FLAGS) -O2 --no-gc -I src tools/amdgpu_probe.hln -o $(BUILD_DIR)/corbel-amdgpu-probe
	./$(BUILD_DIR)/corbel-amdgpu-probe

clean:
	rm -rf $(BUILD_DIR)
