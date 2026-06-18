.data
	msg1: .asciiz "Insira um número: "
	msg2: .asciiz "Insira outro número: "
	msg3: .asciiz "Os números são iguais"
	msg4: .asciiz "Este é o maior: "
	msg5: .asciiz " e este o menor: "
.text
main:

	li $v0 4
	la $a0 msg1
	syscall

	li $v0 5
	syscall
	move $t0, $v0

	li $v0 4
	la $a0 msg2
	syscall

	li $v0 5
	syscall
	move $t1, $v0
	
	beq $t1, $t0, entao1
	j senao1
	
	entao1:
	
		li $v0 4
		la $a0 msg3
		syscall
		j fimse
		
	senao1:
	
	bgt $t0, $t1, entao2
	j senao2
	
	entao2:

	li $v0 4
	la $a0 msg4
	syscall

	li $v0 1
	add $a0, $t0, $zero
	syscall
	
	li $v0 4
	la $a0 msg5
	syscall

	li $v0 1
	add $a0, $t1, $zero
	syscall
	j fimse
	
	senao2:
	
	li $v0 4
	la $a0 msg4
	syscall

	li $v0 1
	add $a0, $t1, $zero
	syscall
	
	li $v0 4
	la $a0 msg5
	syscall

	li $v0 1
	add $a0, $t0, $zero
	syscall
	
	fimse: