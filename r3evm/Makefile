# Makefile.haiku - r3 VM, solo Haiku OS (x86_64)
#
# make          -> r3hai  (VM normal)
# make debug    -> r3haid (VM con memoria compartida para debugger externo)
# make clean


CXX      = g++
CPPFLAGS =
CXXFLAGS = -O2 -Wall -Wextra -fno-exceptions -fno-rtti -fno-strict-aliasing -flto -march=native -mtune=native -fwrapv
LDFLAGS  = -flto -s
# Haiku: dlopen, mmap y compania estan en libroot; no hay -ldl ni -lrt
LDLIBS   =

DESTDIR  =
R3DIR    = ../r3

BIN      = r3hai
DBGBIN   = r3haid
OBJ      = r3.o r3d.o
DEP      = $(OBJ:.o=.d)

.PHONY: all debug clean
.DELETE_ON_ERROR:

all: $(BIN)

debug: $(DBGBIN)

r3hai: r3.o
r3haid: r3d.o | mem
r3hai r3haid:
	$(CXX) $(LDFLAGS) $^ -o $@ $(LDLIBS)
	@if [ -d "$(R3DIR)" ]; then cp $@ "$(R3DIR)/"; echo "-> $(R3DIR)/$@"; fi
	
%.o: %.cpp
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

# r3haid guarda mem/r3code.mem y mem/r3dicc.mem al arrancar
mem:
	mkdir -p mem

clean:
	$(RM) $(OBJ) $(DEP) $(BIN) $(DBGBIN)
	$(RM) -r mem

-include $(DEP)
