UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)
ifeq ($(UNAME_S),Linux)
	ifneq ($(UNAME_M),x86_64)
		$(error This project only supports x86_64 architecture)
	endif
else
	$(error This project only supports Linux OS)
endif

bin: 
	mkdir -p bin

injector: bin injector.cpp
	g++ -std=c++20 injector.cpp -o bin/injector

clean:
	rm -rf bin

all: clean bin injector

.PHONY: all clean bin injector
