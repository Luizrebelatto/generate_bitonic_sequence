.PHONY: build run test clean

build:
	dune build

run:
	dune exec ./main.exe

test:
	dune runtest

clean:
	dune clean
