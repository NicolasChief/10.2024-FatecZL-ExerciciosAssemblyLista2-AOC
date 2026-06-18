.data
	msg1: .asciiz "Insira o seu salário atual: "
	msg2: .asciiz "Este é o seu reajuste: "
.text
main:

	li $v0 4
	la $a0 msg1
	syscall

	li $v0 5
	syscall
	move $t0, $v0
	
	add $t1, $t0, $zero
	mul $t0, $t0, 25
	div $t0, $t0, 100
	add $t0, $t0, $t1

	li $v0 4
	la $a0 msg2
	syscall

	li $v0 1
	add $a0, $t0, $zero
	syscall