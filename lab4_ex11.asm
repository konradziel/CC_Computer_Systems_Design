.global main

.data
A: .word 1,2,3,5,5
N: .word 5
avg: .word 0

.text
main: 
	la $a0,A
	lw $a1,N
	
	move $s0,$a1
	li $a1,0
	addi $a2,$s0,-1
	jal sum
	
	div $v0,$s0
	mflo $s1
	
	j end
	
sum:
	li $v0,0
	move $t0,$a1
	sll $t1,$a1,2
	add $t1,$a0,$t1
	
loop:
	bgt $t0,$a2,sum_out
	lw $t2,0($t1)
	add $v0,$v0,$t2
	addi $t1,$t1,4
	addi $t0,$t0,1
	j loop

sum_out:
	jr $ra

end:
	sw $s1,avg
	li $v0,10
	syscall
