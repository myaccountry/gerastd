CXX = g++
CXXFLAGS = -Wall -g
INCLUDES = -I./gerastr -I./geradict -I./geralist -I./geranode -I./gerasqd \
           -I./gerasqd/gerastack -I./gerasqd/geraqueue -I./gerasqd/geradeque

static: libgerastd.a

libgerastd.a: gerastd.o
	ar rcs $@ $^ \
	./gerastr/gerastr.o \
	./geradict/geradict.o \
	./geralist/geralist.o \
	./geranode/geranode.o \
	./gerasqd/gerasqd.o \
	./gerasqd/gerastack/gerastack.o \
	./gerasqd/geraqueue/geraqueue.o \
	./gerasqd/geradeque/geradeque.o

gerastd.o: gerastd.cpp gerastd.hpp dependencies
	$(CXX) $(CXXFLAGS) -c $< -o $@ $(INCLUDES)

dependencies:
	$(MAKE) -C gerastr static install
	$(MAKE) -C geradict static install
	$(MAKE) -C geralist static install
	$(MAKE) -C geranode static install
	$(MAKE) -C gerasqd static install
	$(MAKE) -C gerasqd/gerastack static install
	$(MAKE) -C gerasqd/geraqueue static install
	$(MAKE) -C gerasqd/geradeque static install

all: dependencies static install clean

install:
	sudo cp libgerastd.a /usr/local/lib/
	sudo cp gerastd.hpp /usr/local/include/

clean:
	rm -f ../gerastd/*/*.o ../gerastd/*/*.a *.o *.a

clean_all: clean
	$(MAKE) -C gerastr clean
	$(MAKE) -C geradict clean
	$(MAKE) -C geralist clean
	$(MAKE) -C geranode clean
	$(MAKE) -C gerasqd clean
	$(MAKE) -C gerasqd/gerastack clean
	$(MAKE) -C gerasqd/geraqueue clean
	$(MAKE) -C gerasqd/geradeque clean

.PHONY: static all install clean clean_all dependencies run_test
