# ==========================================================================
# Generic Makefile for AES Boomerang MILP Tool
# Supports: macOS (Darwin) and Linux
# Features: Auto-detection of Gurobi version, RPATH fixing for macOS,
#           and organized build directory.
# ==========================================================================

# 1. Detect Operating System
UNAME_S := $(shell uname -s)

# 2. Compiler and Directory Settings
CC       := g++
SRCDIR   := src
INCDIR   := include
BUILDDIR := build
TARGET   := aes_boomerang_tool

# 3. Finite Field & Compilation Flags
# AES Polynomial: 0x11b
GF_POLY      := 0x11b
USERDEFINES  := -DGF_POLY=$(GF_POLY)
CFLAGS       := -O3 -mtune=native -march=native -Wall -std=c++17 -DNDEBUG

# Enable OpenMP only on Linux (macOS default clang often lacks it)
ifeq ($(UNAME_S), Linux)
    CFLAGS += -fopenmp
endif

# 4. Gurobi Path & Library Configuration
ifeq ($(UNAME_S), Darwin)
    # --- macOS Configuration ---
    # Automatically find the latest Gurobi version installed in /Library
    GRB_INSTALLED := $(lastword $(sort $(wildcard /Library/gurobi*)))
    GRBPATH       ?= $(GRB_INSTALLED)/macos_universal2
    
    # Extract version numbers for linking (e.g., gurobi1102 -> 110)
    GRB_VERSION_NO := $(shell echo $(notdir $(GRB_INSTALLED)) | sed 's/gurobi//')
    GRB_LIB_VER    := $(shell echo $(GRB_VERSION_NO) | cut -c 1-3)

    # Important: Add RPATH so the OS can find libtbb.dylib and libgurobi.dylib at runtime
    LDFLAGS  := -Wl,-rpath,$(GRBPATH)/lib
    INCLUDES := -I$(INCDIR) -I$(GRBPATH)/include
    LIBS     := -L$(GRBPATH)/lib $(LDFLAGS) -lgurobi_c++ -lgurobi$(GRB_LIB_VER) -lm
else
    # --- Linux Configuration ---
    GRBPATH  ?= /opt/gurobi
    # Adjust 'gurobi95' to your specific version if needed
    INCLUDES := -I$(INCDIR) -I$(GRBPATH)/linux64/include
    LIBS     := -L$(GRBPATH)/linux64/lib -lgurobi_c++ -lgurobi95 -ltbb -lm
endif

# 5. Source and Object File Management
# Find all .cpp files in SRCDIR
SOURCES := $(shell find $(SRCDIR) -type f -name "*.cpp")
# Map source files to object files in BUILDDIR
OBJECTS := $(patsubst $(SRCDIR)/%,$(BUILDDIR)/%,$(SOURCES:.cpp=.o))

# 6. Build Rules
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS)
	@echo "Linking $(TARGET) for $(UNAME_S)..."
	$(CC) $(CFLAGS) $(USERDEFINES) $(INCLUDES) $^ $(LIBS) -o $(TARGET)

# Compile source files into object files
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(dir $@)
	@echo "CC $<"
	$(CC) $(CFLAGS) $(USERDEFINES) $(INCLUDES) -c -o $@ $<

# Clean build artifacts
clean:
	@echo "Cleaning up..."
	rm -rf $(BUILDDIR) $(TARGET)

.PHONY: all clean