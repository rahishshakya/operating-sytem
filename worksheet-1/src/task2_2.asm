%include "asm_io.inc"

segment .data
    result_msg  db  "The sum of the array (1 to 100) is: ", 0

segment .bss
    array       resd    100         ; reserve space for 100 32-bit integers (400 bytes)

segment .text
    global asm_main
asm_main:
    pusha

    ; 1. Initialize array[0..99] with values 1..100
    mov     ecx, 0                  ; array index i = 0
init_loop:
    cmp     ecx, 100
    jge     init_done               ; exit loop when i >= 100

    mov     eax, ecx
    inc     eax                     ; eax = i + 1 (values 1 to 100)
    mov     [array + ecx*4], eax    ; array[i] = i + 1 (each dword is 4 bytes)

    inc     ecx
    jmp     init_loop
init_done:

    ; 2. Sum all 100 elements in the array
    mov     eax, 0                  ; accumulator for sum = 0
    mov     ecx, 0                  ; array index i = 0
sum_loop:
    cmp     ecx, 100
    jge     sum_done                ; exit loop when i >= 100

    add     eax, [array + ecx*4]    ; sum += array[i]

    inc     ecx
    jmp     sum_loop
sum_done:

    ; 3. Output the result
    mov     ebx, eax                ; save total sum in EBX because EAX is used for msg
    mov     eax, result_msg
    call    print_string
    mov     eax, ebx                ; restore total sum into EAX for print_int
    call    print_int
    call    print_nl

    popa
    mov     eax, 0
    ret