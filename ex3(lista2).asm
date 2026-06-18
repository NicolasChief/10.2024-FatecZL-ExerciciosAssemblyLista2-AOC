.data
	msg1: .asciiz "Insira o mês que você nasceu: "
	msg2: .asciiz "Insira o mês atual: "
	msg3: .asciiz "Insira o ano que você nasceu: "
	msg4: .asciiz "Insira o ano atual: "
	msg5: .asciiz "Esta é a sua idade em meses: "
	msg6: .asciiz "Insira um mês válido: "
.text
main:

	li $v0 4
	la $a0 msg1
	syscall

	li $v0 5
	syscall
	move $t0, $v0
	
	enquanto1:
	
	bgt $t0, 12, entao2
	j senao2
	
	entao2:
	
	li $v0 4
	la $a0 msg6
	syscall

	li $v0 5
	syscall
	move $t0, $v0
	
	j enquanto1
	
	senao2:
	
	li $v0 4
	la $a0 msg2
	syscall

	li $v0 5
	syscall
	move $t1, $v0
	
	enquanto2:
	
	bgt $t1, 12, entao3
	j senao3
	
	entao3:
	
	li $v0 4
	la $a0 msg6
	syscall

	li $v0 5
	syscall
	move $t1, $v0
	
	j enquanto2
	
	senao3:
	
	li $v0 4
	la $a0 msg3
	syscall

	li $v0 5
	syscall
	move $t2, $v0
	
	li $v0 4
	la $a0 msg4
	syscall

	li $v0 5
	syscall
	move $t3, $v0

		sub $s0, $t3, $t2
		mul $s0, $s0, 12
		
		bgt $t0, $t1, entao
		j senao
		
		entao:
		
		sub $s1, $t0, $t1
		j fimse
		
		senao:
		
		sub $s1, $t1, $t0
		
		fimse:
		
	add $s0, $s0, $s1
	
	li $v0 4
	la $a0 msg5
	syscall

	li $v0 1
	add $a0, $s0, $zero
	syscall
	
	