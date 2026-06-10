.data
    msg1:     .asciiz "\nDigite um número entre 2 e 9999: "
    msg2:     .asciiz "\n"
    msg3:     .asciiz "\nQuantidade de números não primos de 1 até o valor digitado: "
    msg_erro: .asciiz "\nNúmero inválido! Digite um número entre 2 e 9999: "

.text
verifica:
    li $v0, 4
    la $a0, msg1
    syscall
    li $v0, 5
    syscall
    add $t0, $v0, 0

    bge $t0, 10000, erro
    ble $t0, 1, erro
    j valido

erro:
    li $v0, 4
    la $a0, msg_erro
    syscall
    li $v0, 5
    syscall
    add $t0, $v0, 0
    bge $t0, 10000, erro
    ble $t0, 1, erro

valido:
    li $t1, 0
    li $t2, 1

conta:
    bgt $t2, $t0, final
    add $t2, $t2, 1

    li $t3, 2
    li $t4, 1

testa_divisor:
    bge $t3, $t2, verifica_primo
    rem $t5, $t2, $t3
    bne $t5, $0, incrementa_j
    li $t4, 0
    j verifica_primo

incrementa_j:
    add $t3, $t3, 1
    j testa_divisor

verifica_primo:
    bne $t4, $0, conta
    add $t1, $t1, 1
    j conta

final:
    li $v0, 4
    la $a0, msg3
    syscall
    li $v0, 1
    move $a0, $t1
    syscall
    li $v0, 4
    la $a0, msg2
    syscall
    li $v0, 10
    syscall