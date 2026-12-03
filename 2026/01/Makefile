CXX := clang++
CXXFLAGS := -std=c++26
SRC := main.cpp
TARGET := a.out

.PHONY: build run

build:
	$(CXX) $(CXXFLAGS) $(SRC)

run: build
	./$(TARGET)
