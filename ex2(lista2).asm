.data
	msg1: .asciiz "Insira um número: "
	msg2: .asciiz "Insira outro número: "
	msg3: .asciiz "Este agora é seu primeiro número: "
	msg4: .asciiz "\nEste agora é seu segundo número: "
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

	move $s0, $t0
	move $t0, $t1
	move $t1, $s0
	
	li $v0 4
	la $a0 msg3
	syscall

	li $v0 1
	add $a0, $t0, $zero
	syscall
	
	li $v0 4
	la $a0 msg4
	syscall

	li $v0 1
	add $a0, $t1, $zero
	syscall