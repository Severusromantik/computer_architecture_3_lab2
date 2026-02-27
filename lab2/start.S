// configuration of prossesor
.syntax unified
.cpu cortex-m4
.thumb

// inicialization  of vectors table and main program
.global vtable
.global _hard_reset

// vectors table  structure
.type vtable, %object
vtable:
	.word _stack_start
	.word _hard_reset + 1
	.size vtable, . - vtable

// main program structure
_hard_reset:
	ldr r0, =_stack_start
	mov sp, r0

	bl lab1

// loop cycle 
_loop:
	b _loop
