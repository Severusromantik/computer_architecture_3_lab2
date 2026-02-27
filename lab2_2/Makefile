#block of our variables
SDK_PREFIX = arm-none-eabi-
CC = $(SDK_PREFIX)gcc
OBJCOPY = $(SDK_PREFIX)objcopy
FLAGS = -mcpu=cortex-m4 -mthumb -g3 -O0 -Wall

#final target to create file "firmware.bin"
all: firmware.bin

#Linking. Output file - "firmware.elf"
firmware.bin: start.o lab1.o
	$(CC) start.o lab1.o $(FLAGS) -nostdlib -T./lscript.ld -o firmware.elf
	$(OBJCOPY) -O binary firmware.elf firmware.bin

#Changing to machine code start
start.o: start.S
	$(CC) -x assembler-with-cpp -c $(FLAGS) start.S -o start.o

#Vhanging to machine code lab1
lab1.o: lab1.S
	$(CC) -x assembler-with-cpp -c $(FLAGS) lab1.S -o lab1.o

#automation "qemu" command
qemu: firmware.bin
	qemu-system-gnuarmeclipse --board STM32F4-Discovery --mcu STM32F407VG --image firmware.bin -s -S
#creating of "clean" command
clean:
	rm -f *.o *.elf *.bin

 
