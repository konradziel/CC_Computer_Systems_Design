.global main

.data
n: .word 3
r: .word 0

.text
main: 
	lw $t0,n
	li $t1,1
	
fac:
	beqz $t0,end
	mul $t1, $t1, $t0
    	addi $t0, $t0, -1
    	j fac

end:
	sw $t1,r
	li $v0,10
	syscall
