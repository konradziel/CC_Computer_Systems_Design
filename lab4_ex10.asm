.global main

.data
i: .word 3
a: .word 1,2,-3,-4,-5
y: .word 2

.text
main: 
	lw $s0,i
	la $s1,a
	lw $s2,y
	
	mul $t0,$s0,4
	add $t0,$s1,$t0
	lw $t0,4($t0)
	jal abs
	add $s2,$s2,$t0
	j end
	
abs:
	bgez $t0,abs_out
	mul $t0,$t0,-1	
abs_out:	
	jr $ra

end:
	sw $s2,y
	li $v0,10
	syscall
