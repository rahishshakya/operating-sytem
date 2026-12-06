%include "asm_io.inc"

segment .data
    prompt_name     db  "Enter your name: ", 0
    prompt_count    db  "Enter number of times (51-99): ", 0
    welcome_msg     db  "Welcome, ", 0
    excl_msg        db  "!", 0
    err_small       db  "Error: Number is too small (must be > 50).", 0
    err_large       db  "Error: Number is too large (must be < 100).", 0

segment .bss
    user_name       resb    64      ; buffer for up to 63 chars + null terminator
    count           resd    1

segment .text
    global asm_main
asm_main:
    pusha

    ; 1. Ask for user's name
    mov     eax, prompt_name
    call    print_string

    ; Read characters into user_name until Enter (ASCII 10)
    mov     edi, user_name
    mov     ecx, 63                 ; max characters to prevent buffer overflow
read_name_loop:
    call    read_char               ; returns char in AL
    cmp     al, 10                  ; check for newline ('\n')
    je      done_reading_name
    mov     [edi], al
    inc     edi
    loop    read_name_loop
done_reading_name:
    mov     byte [edi], 0           ; null-terminate the string

    ; 2. Ask for number of times
    mov     eax, prompt_count
    call    print_string
    call    read_int
    mov     [count], eax

    ; 3. Validate: must be > 50 and < 100
    cmp     eax, 50
    jle     too_small               ; if count <= 50, jump to error
    cmp     eax, 100
    jge     too_large               ; if count >= 100, jump to error

    ; 4. Valid input: print welcome message 'count' times
    mov     ecx, [count]            ; loop counter
print_loop:
    mov     eax, welcome_msg
    call    print_string
    mov     eax, user_name
    call    print_string
    mov     eax, excl_msg
    call    print_string
    call    print_nl
    loop    print_loop              ; decrements ECX and jumps if ECX != 0
    jmp     end_program

too_small:
    mov     eax, err_small
    call    print_string
    call    print_nl
    jmp     end_program

too_large:
    mov     eax, err_large
    call    print_string
    call    print_nl

end_program:
    popa
    mov     eax, 0
    ret