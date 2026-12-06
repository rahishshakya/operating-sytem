; asm_io.asm
; Assembly I/O routines using the C standard library (Linux Version - No Underscores)

%define NL 10

segment .data
    int_format      db  "%d", 0
    string_format   db  "%s", 0
    reg_format      db  "Register Dump # %d", NL
                    db  "EAX = %.8X EBX = %.8X ECX = %.8X EDX = %.8X", NL
                    db  "ESI = %.8X EDI = %.8X EBP = %.8X ESP = %.8X", NL
                    db  "EIP = %.8X FLAGS = %.4X", NL, 0
    mem_format      db  "Memory Dump # %d Address = %.8X", NL, 0
    stack_format    db  "Stack Dump # %d", NL
                    db  "EBP = %.8X ESP = %.8X", NL, 0
    math_format     db  "Math Coprocessor Dump # %d Control Word = %.4X Status Word = %.4X", NL, 0
    valid_src       db  "Valid", 0
    invalid_src     db  "Invalid", 0

segment .bss
    int_buffer      resd 1
    char_buffer     resb 2

segment .text
    global  read_int, print_int, print_string, read_string
    global  read_char, print_char, print_nl
    global  sub_dump_regs, sub_dump_mem, sub_dump_math, sub_dump_stack

    ; C library functions (Linux names - NO underscores)
    extern  scanf, printf, getchar, putchar

; =============================================
; READ_INT
; =============================================
read_int:
    pusha
    push    dword int_buffer
    push    dword int_format
    call    scanf
    add     esp, 8
    popa
    mov     eax, [int_buffer]
    ret

; =============================================
; PRINT_INT
; =============================================
print_int:
    pusha
    push    eax
    push    dword int_format
    call    printf
    add     esp, 8
    popa
    ret

; =============================================
; PRINT_STRING
; =============================================
print_string:
    pusha
    push    eax
    push    dword string_format
    call    printf
    add     esp, 8
    popa
    ret

; =============================================
; READ_STRING
; =============================================
read_string:
    pusha
    mov     edi, eax        

read_string_loop:
    call    getchar        
    
    cmp     al, 10          ; Check for Newline
    je      read_string_done
    cmp     al, 13          ; Check for Carriage Return
    je      read_string_done

    mov     [edi], al       
    inc     edi             
    jmp     read_string_loop

read_string_done:
    mov     byte [edi], 0   
    popa
    ret

; =============================================
; READ_CHAR
; =============================================
read_char:
    pusha
    call    getchar
    mov     [int_buffer], eax
    popa
    mov     eax, [int_buffer]
    ret

; =============================================
; PRINT_CHAR
; =============================================
print_char:
    pusha
    and     eax, 0FFh       
    push    eax
    call    putchar
    add     esp, 4
    popa
    ret

; =============================================
; PRINT_NL
; =============================================
print_nl:
    pusha
    push    dword 10        
    call    putchar
    add     esp, 4
    popa
    ret

; =============================================
; DEBUGGING ROUTINES
; =============================================
sub_dump_regs:
    push    ebp
    mov     ebp, esp
    pusha
    pushf
    push    dword [ebp+4]   
    push    dword [ebp+8]   
    lea     eax, [ebp+12]   
    push    eax
    push    dword [ebp]     
    push    edi
    push    esi
    push    edx
    push    ecx
    push    ebx
    push    dword [ebp+12]  
    push    dword reg_format
    call    printf
    add     esp, 44
    popf
    popa
    pop     ebp
    ret     4

sub_dump_mem:
    push    ebp
    mov     ebp, esp
    pusha
    push    dword [ebp+12]
    push    dword [ebp+16]
    push    dword mem_format
    call    printf
    add     esp, 12
    popa
    pop     ebp
    ret     12

sub_dump_stack:
    push    ebp
    mov     ebp, esp
    pusha
    push    dword [ebp+12]
    push    dword [ebp+16]
    push    dword [ebp+20]
    push    dword stack_format
    call    printf
    add     esp, 16
    popa
    pop     ebp
    ret     12

sub_dump_math:
    push    ebp
    mov     ebp, esp
    pusha
    push    dword [ebp+8]
    push    dword math_format
    call    printf
    add     esp, 8
    popa
    pop     ebp
    ret     4

; Disable executable stack warning
section .note.GNU-stack noalloc noexec nowrite progbits