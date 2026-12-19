export DEVKITPRO ?= /opt/devkitpro
export DEVKITPPC ?= $(DEVKITPRO)/devkitPPC

TARGET     := app
SRC_FOLDER := source
OBJ_FOLDER := objects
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
OBJ        := $(patsubst $(SRC_FOLDER)/%.cpp,$(OBJ_FOLDER)/%.cpp.o,$(SOURCES))
DEPS       := $(OBJ:.o=.d)

ELF        := $(BUILD)/$(TARGET).elf
RPX        := $(BUILD)/$(TARGET).rpx
WUHB       := $(BUILD)/$(TARGET).wuhb

.PHONY: all clean

all: $(RPX) $(WUHB)

$(OBJ_FOLDER)/%.cpp.o: $(SRC_FOLDER)/%.cpp
	@mkdir -p $(@D)
	$(CXX) $(CXXFLAGS) -c $< -o $@

-include $(DEPS)

$(ELF): $(OBJ)
	@mkdir -p $(@D)
	$(LD) $(LDFLAGS) $^ -lwut -lm -o $@

$(RPX): $(ELF)
	$(ELF2RPL) $< $@

$(WUHB): $(RPX) $(ICON)
	$(WUHBTOOL) $< $@ --name="wiiu example" --short-name="homebrew" --author="$(AUTHOR)" --icon=$(ICON)

clean:
	@rm -rf $(BUILD) $(OBJ_FOLDER)
	@echo "clean ..."
