// start initialization
.syntax unified
.global lab1

// definition of variables
#define A #5
#define B #3
#define C #2

// solving our function (personal variant)
lab1:
	push {lr}

	mov r0, A	// our variables
	mov r1, B
	mov r2, C

	ands r3, r0, #1	// r3 = (r0 and 1) a%2 = 0 a!%2 = 1

	ittt eq		// if ands = 0

	// then
	moveq r4, r0, lsl #1	// a << 1
	moveq r5, r1, lsl #1	// b << 1
	moveq r6, r2, lsr #1	// c << 1

	// else
	itt ne
	addne r4, r0, r1	// a + b
	addne r4, r4, r2	// a + b + c

	// if ands = 0
	it eq
	muleq r0, r4, r5	// (a<<1) * (b>>1)
	it eq
	muleq r0, r0, r6	// * (c>>)

	// if ends != 0
	it ne
	movne r5, #1
	it ne
	lslne r0, r5, r4	// r0 = 1 << (a+b+c)

	pop {pc}
