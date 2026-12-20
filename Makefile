export DEVKITPRO ?= /opt/devkitpro
export DEVKITPPC ?= $(DEVKITPRO)/devkitPPC

TARGET     := app
SRC_FOLDER := source
BUILD      := build
ICON       := data/icon.png
AUTHOR     := me

PREFIX     := $(DEVKITPPC)/bin/powerpc-eabi-
CXX        := $(PREFIX)g++
LD         := $(PREFIX)g++
ELF2RPL    := $(DEVKITPRO)/tools/bin/elf2rpl
WUHBTOOL   := $(DEVKITPRO)/tools/bin/wuhbtool

WUT_ROOT   := $(DEVKITPRO)/wut
ARCH       := -mcpu=750 -meabi -mhard-float
CXXFLAGS   := $(ARCH) -O2 -Wall -Wextra -std=gnu++20 -fno-exceptions -fno-rtti -MMD -MP -I$(WUT_ROOT)/include
WUT_SPECS  := $(DEVKITPRO)/wut/share/wut.specs
LDFLAGS    := $(ARCH) -specs=$(WUT_SPECS) -L$(WUT_ROOT)/lib

SOURCES    := $(wildcard $(SRC_FOLDER)/*.cpp)
OBJ        := $(patsubst $(SRC_FOLDER)/%.cpp,$(BUILD)/%.cpp.o,$(SOURCES))
DEPS       := $(OBJ:.o=.d)

ELF        := $(TARGET).elf
RPX        := $(TARGET).rpx
WUHB       := $(TARGET).wuhb

.PHONY: all clean

all: $(RPX) $(WUHB)

$(BUILD)/%.cpp.o: $(SRC_FOLDER)/%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) -c $< -o $@

-include $(DEPS)

$(ELF): $(OBJ)
	$(LD) $(LDFLAGS) $^ -lwut -lm -o $@

$(RPX): $(ELF)
	$(ELF2RPL) $< $@

$(WUHB): $(RPX) $(ICON)
	$(WUHBTOOL) $< $@ --name="wiiu example" --short-name="homebrew" --author="$(AUTHOR)" --icon=$(ICON)

clean:
	@rm -rf $(BUILD) $(ELF) $(RPX) $(WUHB)
	@echo "clean ..."
