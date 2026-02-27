// start inicialization
.syntax unified
.global lab1

// definition of variables
#define A #3
#define B #2
#define C #4

// solving our function (var 4)
lab1:
	push {lr}

	mov r0, A	// our variables
	mov r1, B
	mov r2, C

	mul r3, r0, r1	// condition result r3 = a * b

	cmp r3, #10	// comparise with 10

	ite ge		// if-then-else block  (ge - greater of equal)
	orrge r4, r0, r1	//orrge - r4 = a | b
	mullt r4, r0, r1	//mullt - r4 = a * b

	mul r0, r4, r2		// final result(r0) = r4 * c

	pop {pc}

