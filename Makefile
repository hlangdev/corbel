HLC ?= $(shell command -v hlc 2>/dev/null || echo $(HOME)/.local/bin/hlc)
BUILD_DIR ?= build
BACKEND_FLAGS ?= --backend c

.PHONY: all test probe-amdgpu clean

all: test

test:
	$(HLC) test $(BACKEND_FLAGS) -I src tests/abi_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/pass_list_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/corbel_ir_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/rdna3_isa_test.hln
	$(HLC) test $(BACKEND_FLAGS) -I src tests/sw_raster_test.hln

probe-amdgpu:
	mkdir -p $(BUILD_DIR)
	$(HLC) $(BACKEND_FLAGS) -O2 --no-gc -I src tools/amdgpu_probe.hln -o $(BUILD_DIR)/corbel-amdgpu-probe
	./$(BUILD_DIR)/corbel-amdgpu-probe

clean:
	rm -rf $(BUILD_DIR)
