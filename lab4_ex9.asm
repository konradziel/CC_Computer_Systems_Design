.global main

.data
a: .word 3
b: .word 2
c: .word 0
d: .word 2
r: .word 0

.text
main: 
	lw $t0,a
	lw $t1,b
	lw $t2,c
	lw $t3,d
	jal f
	sw $t4,r
	j end

f:
	addi $sp,$sp,-4
	sw $ra,0($sp)
	move $t5,$t0
	move $t6,$t1
	jal func
	move $t5,$t4
	add $t6,$t2,$t3
	jal func
	lw $ra,0($sp)
	addi $sp,$sp,4
	jr $ra
	
func:	
	add $t4,$t5,$t6
	jr $ra

end:
	li $v0,10
	syscall
