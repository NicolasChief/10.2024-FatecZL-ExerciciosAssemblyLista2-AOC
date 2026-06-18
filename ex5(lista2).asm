.data
	msg1: .asciiz "Digite o coeficiente A: "
	msg2: .asciiz "Digite o coeficiente B: "
	msg3: .asciiz "Digite o coeficiente C: "
	msg4: .asciiz "Duas raízes reais"
	msg5: .asciiz "Uma raíz real"
	msg6: .asciiz "Não existem raízes reais"
.text
main:
	
	li $v0, 4
	la $a0, msg1
	syscall 
	
	li $v0, 5
	syscall
	move $t0, $v0
	
	li $v0, 4
	la $a0, msg2
	syscall 
	
	li $v0, 5
	syscall
	move $t1, $v0
	
	li $v0, 4
	la $a0, msg3
	syscall 
	
	li $v0, 5
	syscall
	move $t2, $v0
	
	mul $s0, $t1, $t1
	mul $s1, $t0, -4
	mul $s1, $t2, $s1
	add $s0, $s0, $s1
	
	bgt $s0, 0, entao1
	j senao1
	
	entao1:
	
	li $v0, 4
	la $a0, msg4
	syscall 
	j fimse
	
	senao1:
	
	blt $s0, 0, entao2
	j senao2
	
	entao2:
	
	li $v0, 4
	la $a0, msg6
	syscall 
	j fimse
	
	senao2:
	
	li $v0, 4
	la $a0, msg5
	syscall 
	
	fimse: