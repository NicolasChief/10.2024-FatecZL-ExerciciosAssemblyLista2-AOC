.data
	msg1: .asciiz "Insira o valor em dólares: "
	msg2: .asciiz "Este é seu valor em reais (R$): "
.text
main:

	li $v0 4
	la $a0 msg1
	syscall

	li $v0 5
	syscall
	move $t0, $v0

	mul $t0, $t0, 5
	
	li $v0 4
	la $a0 msg2
	syscall

	li $v0 1
	add $a0, $t0, $zero
	syscall