.data
	msg1: .asciiz "Digite um número com 3 algarismos: "
	msg2: .asciiz "Digite um número válido: "
	msg3: .asciiz "Esta é a sua centena: "
	msg4: .asciiz "\nEsta é a sua dezena: "
	msg5: .asciiz "\nEsta é a sua unidade: "
.text
main:
	
	li $v0, 4
	la $a0, msg1
	syscall 
	
	li $v0, 5
	syscall
	move $s0, $v0
	
enquanto:
	
	bgt $s0, 999, entao
	blt $s0, 100, entao
	j senao
	
entao:
	
	li $v0, 4
	la $a0, msg2
	syscall 
	
	li $v0, 5
	syscall
	move $s0, $v0
	j enquanto
	
senao:	
	
	div $t0, $s0, 100
	mul $s1, $t0, 100
	sub $s0, $s0, $s1
	
	li $v0, 4
	la $a0, msg3
	syscall 
	
	li $v0 1
	add $a0, $t0, $zero
	syscall
	
	div $t1, $s0, 10
	mul $s1, $t1, 10
	sub $s0, $s0, $s1
	
	li $v0, 4
	la $a0, msg4
	syscall 
	
	li $v0 1
	add $a0, $t1, $zero
	syscall
	
	div $t2, $s0, 1
	
	li $v0, 4
	la $a0, msg5
	syscall 
	
	li $v0 1
	add $a0, $t2, $zero
	syscall