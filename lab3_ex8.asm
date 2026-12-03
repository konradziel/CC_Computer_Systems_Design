.global main

.data
n: .word 3
x: .word 2
r: .word 0

.text
main: 
	lw $t0,n
	lw $t4,x
	li $t1,1
	li $t2,1
	addi $t3,$t0,1
	
fac:	
	beq $t2,$t3,end
	mul $t1, $t1,$t4
    	addi $t2,$t2,1
    	j fac

end:
	sw $t1,r
	li $v0,10
	syscall
