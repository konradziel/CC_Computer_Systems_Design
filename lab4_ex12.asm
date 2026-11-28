.global main

.data
str: .asciiz "1875"

.text
main:
la $a0,str #a0:=&str
jal konwersja #v0:=liczba albo -1

move $a0,$v0 #wypisanie wyniku
li $v0,1
syscall

li $v0,10
syscall

konwersja:
	li $v0,0 #wynik:=0
	li $t1,10 #sta³a 10
loop:
	lb $t0,0($a0) #t0:=kolejny znak
	beq $t0,$zero,end_k #null -> koniec

	slti $t2,$t0,48 #znak < '0' ?
	bne $t2,$zero,blad
	slti $t2,$t0,58 #znak <= '9' ?
	beq $t2,$zero,blad

	mul $v0,$v0,$t1 #wynik:=wynik*10
	addi $t0,$t0,-48 #znak -> cyfra
	add $v0,$v0,$t0 #wynik:=wynik+cyfra

	addi $a0,$a0,1 #nastêpny znak
	j loop
blad:
	li $v0,-1
end_k:
	jr $ra