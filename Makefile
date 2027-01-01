# Configuration options.
cc       = gcc
prefix   = $(HOME)/local
openmp   = not-set
gdb      = not-set
assert   = not-set
assert2  = not-set
debug    = not-set
gprof    = not-set
valgrind = not-set
gkregex  = not-set
gkrand   = not-set
shared   = not-set


# Basically proxies everything to the builddir cmake.
cputype = $(shell uname -m | sed "s/\\ /_/g")
systype = $(shell uname -s)

BUILDDIR = build/$(systype)-$(cputype)

# Process configuration options.
CONFIG_FLAGS = -DCMAKE_VERBOSE_MAKEFILE=1
ifneq ($(gdb), not-set)
    CONFIG_FLAGS += -DGDB=$(gdb)
endif
ifneq ($(assert), not-set)
    CONFIG_FLAGS += -DASSERT=$(assert)
endif
ifneq ($(assert2), not-set)
    CONFIG_FLAGS += -DASSERT2=$(assert2)
endif
ifneq ($(debug), not-set)
    CONFIG_FLAGS += -DDEBUG=$(debug)
endif
ifneq ($(gprof), not-set)
    CONFIG_FLAGS += -DGPROF=$(gprof)
endif
ifneq ($(valgrind), not-set)
    CONFIG_FLAGS += -DVALGRIND=$(valgrind)
endif
ifneq ($(openmp), not-set)
    CONFIG_FLAGS += -DOPENMP=$(openmp)
endif
ifneq ($(gkregex), not-set)
    CONFIG_FLAGS += -DGKREGEX=$(gkregex)
endif
ifneq ($(gkrand), not-set)
    CONFIG_FLAGS += -DGKRAND=$(gkrand)
endif
ifneq ($(prefix), not-set)
    CONFIG_FLAGS += -DCMAKE_INSTALL_PREFIX="$(abspath $(prefix))"
endif
ifneq ($(cc), not-set)
    CONFIG_FLAGS += -DCMAKE_C_COMPILER=$(cc)
endif
ifneq ($(cputype), x86_64)
    CONFIG_FLAGS += -DNO_X86=ON
endif
ifeq ($(systype), Darwin)
    sysroot = $(shell $(cc) -print-sysroot 2>/dev/null || echo not-set)
    ifneq ($(sysroot), not-set)
	CONFIG_FLAGS += -DCMAKE_OSX_SYSROOT=$(sysroot)
    endif
endif
ifneq ($(shared), not-set)
    CONFIG_FLAGS += -DSHARED=1
endif

define run-config
cmake "$(CURDIR)" -B"$(BUILDDIR)" $(CONFIG_FLAGS)
endef

# "make help" prints the options that "make config" accepts. "make config help"
# prints the same text and configures nothing: when help is one of the goals,
# every other goal on the command line gets an empty recipe.
ifneq ($(filter help,$(MAKECMDGOALS)),)

OTHERGOALS = $(filter-out help,$(MAKECMDGOALS))
ifneq ($(OTHERGOALS),)
$(OTHERGOALS):
	@:
endif

help:
	@echo "Usage: make config [option=value ...]"
	@echo ""
	@echo "Configures the GKlib build under build/<system>-<cpu> and deletes any"
	@echo "earlier configuration. Run 'make' and 'make install' after it."
	@echo ""
	@echo "Build options:"
	@echo "  cc=[compiler]   The C compiler to use [default: gcc]"
	@echo "  prefix=[PATH]   The installation prefix [default: ~/local]"
	@echo "  shared=1        Build a shared library instead of a static one"
	@echo "                  [default: static library]"
	@echo "  openmp=1        Build with OpenMP support [default: off]"
	@echo "  gkregex=1       Use the regular-expression code that comes with GKlib"
	@echo "                  instead of the regex.h of the system [default: off]"
	@echo "  gkrand=1        Use the random-number generator that comes with GKlib"
	@echo "                  instead of the one of the C library [default: off]"
	@echo ""
	@echo "Debugging options [default: all off]:"
	@echo "  gdb=1           Compile with -g and without -O3"
	@echo "  debug=1         Compile with -g and -DDEBUG, and without -O3"
	@echo "  assert=1        Enable the assertions"
	@echo "  assert2=1       Enable the additional, very expensive assertions"
	@echo "  gprof=1         Compile with -pg for profiling with gprof"
	@echo ""
	@echo "Example:"
	@echo "  make config cc=clang prefix=~/local shared=1"
	@echo ""
	@echo "Other commands: make, make install, make uninstall, make clean,"
	@echo "make distclean."

else

all clean install: $(BUILDDIR)
	cmake --build $(BUILDDIR) --target $@

uninstall:
	 xargs rm < $(BUILDDIR)/install_manifest.txt

$(BUILDDIR):
	$(run-config)

config: distclean
	$(run-config)

distclean:
	rm -rf $(BUILDDIR)

remake:
	find . -name CMakeLists.txt -exec touch {} ';'

endif

.PHONY: config distclean all clean install uninstall remake help
