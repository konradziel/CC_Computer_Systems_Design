.global main

.data
n: .word 5
r: .word 0


.text
main:
lw $s0,n
li $t0,0
li $t1,1

beqz $s0, returnZero
li $t2,1

fib:
	beq $t2,$s0,end
	add $t3,$t0,$t1
	move $t0,$t1
	move $t1,$t3
	addi $t2,$t2,1
	j fib

returnZero:
	li $t1,0	

end:
	sw $t1,r
	li $v0,10
	syscall