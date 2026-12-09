Q ?= @
CC = arm-none-eabi-gcc
NM = arm-none-eabi-nm
NWLINK = npx --yes -- nwlink@0.0.19
BUILD_DIR = target

define object_for
$(addprefix $(BUILD_DIR)/,$(addsuffix .o,$(basename $(1))))
endef

src = $(addprefix src/,\
  main.c \
)

CFLAGS = -mcpu=cortex-m7 -mthumb -mfpu=fpv5-sp-d16 -mfloat-abi=hard
CFLAGS += -Isrc
CFLAGS += -Os -Wall -Wextra -std=c99 -fno-builtin -fno-jump-tables -fno-reorder-functions
LDFLAGS = -Wl,--relocatable -nostartfiles --specs=nano.specs -lm -lc -lgcc

.PHONY: build
build: $(BUILD_DIR)/maths-ch2-exp.nwa
	@echo "SYMBOLS $<"
	$(Q) $(NM) -u $<

.PHONY: check
check: $(BUILD_DIR)/maths-ch2-exp.bin

.PHONY: run
run: $(BUILD_DIR)/maths-ch2-exp.nwa
	@echo "INSTALL $<"
	$(Q) $(NWLINK) install-nwa $<

$(BUILD_DIR)/%.bin: $(BUILD_DIR)/%.nwa
	@echo "BIN     $@"
	$(Q) $(NWLINK) nwa-bin $< $@

$(BUILD_DIR)/maths-ch2-exp.nwa: $(call object_for,$(src)) $(BUILD_DIR)/icon.o
	@echo "LD      $@"
	$(Q) $(CC) $^ $(CFLAGS) $(LDFLAGS) -o $@

$(addprefix $(BUILD_DIR)/,%.o): %.c | $(BUILD_DIR)
	@echo "CC      $^"
	$(Q) $(CC) $(CFLAGS) -c $^ -o $@

$(BUILD_DIR)/icon.o: src/icon.png | $(BUILD_DIR)
	@echo "ICON    $<"
	$(Q) $(NWLINK) png-icon-o $< $@

.PRECIOUS: $(BUILD_DIR)
$(BUILD_DIR):
	@echo "MKDIR   $@"
	$(Q) mkdir -p $@/src

.PHONY: clean
clean:
	@echo "CLEAN"
	$(Q) rm -rf $(BUILD_DIR)
