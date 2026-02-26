CC := g++
SRCDIR := src
INCDIR := include
BUILDDIR := build
TARGET := aes_boomerang_tool


GRBPATH ?= /opt/gurobi
GF_POLY := 0x11b

CFLAGS := -O3 -mtune=native -march=native -fopenmp -Wall -std=c++11 -DNDEBUG
USERDEFINES := -DGF_POLY=$(GF_POLY)
INCLUDES := -I$(INCDIR) -I$(GRBPATH)/linux64/include
LIBS := -L$(GRBPATH)/linux64/lib -lgurobi_c++ -lgurobi95 -ltbb -lm

SOURCES := $(shell find $(SRCDIR) -type f -name "*.cpp")
OBJECTS := $(patsubst $(SRCDIR)/%,$(BUILDDIR)/%,$(SOURCES:.cpp=.o))

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) $(USERDEFINES) $(INCLUDES) $^ $(LIBS) -o $(TARGET)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CC) $(CFLAGS) $(USERDEFINES) $(INCLUDES) -c -o $@ $<

clean:
	rm -rf $(BUILDDIR) $(TARGET)

.PHONY: clean
