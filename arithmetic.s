# This example produces (g + h) - (i + j), which is -4
# used other examples given by website as a guide

# hard coding values
.data
g:        .word      1
h:        .word      2
i:        .word      3
j:        .word      4

str:        .string      " (g + h) - (i + j) = "

.text
main:
    #loading values stored as word 32bit into registers
    lw t0, g
    lw t1, h
    lw t2, i
    lw t3, j
    
    # g + h
    add t4, t0, t1

    # i + j
    add t5, t2, t3

    # t6 = (g + h) - (i + j)
    sub t6, t4, t5
    
    # print string
    la a0, str
    li a7, 4
    ecall

    # print integer result
    mv a0, t6
    li a7, 1
    ecall
    
exit:
    # Exit program
    li a7, 10
    ecall

    