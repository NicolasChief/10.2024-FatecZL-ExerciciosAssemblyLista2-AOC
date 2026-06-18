.data
	msg0: .asciiz "Digite um valor válido: "
	msg1: .asciiz "Digite o valor do produto: "
	msg2: .asciiz "Digite o valor da parcela: "
	msg3: .asciiz "Serão feitas essa quantidade de parcelas: "
.text
main:
	
	li $v0, 4
	la $a0, msg1
	syscall 
	
	li $v0, 5
	syscall
	move $t0, $v0
	
enquanto:

	bgt $t0, 9999, entao
	blt $t0, 1000, entao
	j senao

	entao:
	
	li $v0, 4
	la $a0, msg0
	syscall 
	
	li $v0, 5
	syscall
	move $t0, $v0
	j enquanto
	
	senao:
	
	li $v0, 4
	la $a0, msg2
	syscall 
	
	li $v0, 5
	syscall
	move $t1, $v0
	
enquanto1:

	bgt $t1, 500, entao
	blt $t1, 100, entao
	j senao1

	entao1:
	
	li $v0, 4
	la $a0, msg0
	syscall 
	
	li $v0, 5
	syscall
	move $t1, $v0
	j enquanto1
	
	senao1:
	
	div $s0, $t0, $t1
	
	li $v0, 4
	la $a0, msg3
	syscall 
	
	li $v0 1
	add $a0, $s0, $zero
	syscall