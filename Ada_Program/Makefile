GNAT = gnatmake		# Ada Compiler
TARGET = myprogram

$(TARGET): hello_world.adb
	$(GNAT) hello_world.adb

clean:
	rm -f *.o *.ali hello_world
