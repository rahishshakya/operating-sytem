%include "asm_io.inc"

segment .data
    prompt_start    db  "Enter start of range (1-100): ", 0
    prompt_end      db  "Enter end of range (1-100): ", 0
    result_msg      db  "The sum of the selected range is: ", 0
    err_range       db  "Error: Invalid range. Must satisfy 1 <= start <= end <= 100.", 0

segment .bss
    array           resd    100     ; 100 32-bit integers
    start_val       resd    1
    end_val         resd    1

segment .text
    global asm_main
asm_main:
    pusha

    ; 1. Initialize array[0..99] with values 1..100
    mov     ecx, 0
init_loop:
    cmp     ecx, 100
    jge     init_done

    mov     eax, ecx
    inc     eax                     ; value = i + 1
    mov     [array + ecx*4], eax

    inc     ecx
    jmp     init_loop
init_done:

    ; 2. Read start and end values from user
    mov     eax, prompt_start
    call    print_string
    call    read_int
    mov     [start_val], eax

    mov     eax, prompt_end
    call    print_string
    call    read_int
    mov     [end_val], eax

    ; 3. Validate range: 1 <= start_val <= end_val <= 100
    mov     eax, [start_val]
    mov     ebx, [end_val]

    cmp     eax, 1
    jl      invalid_range           ; start < 1
    cmp     ebx, 100
    jg      invalid_range           ; end > 100
    cmp     eax, ebx
    jg      invalid_range           ; start > end

    ; 4. Sum array elements from index (start_val - 1) to (end_val - 1)
    mov     ecx, [start_val]
    dec     ecx                     ; 0-based start index
    mov     edx, [end_val]
    dec     edx                     ; 0-based end index
    mov     eax, 0                  ; running sum = 0

range_sum_loop:
    cmp     ecx, edx
    jg      range_sum_done          ; stop once index > end_index

    add     eax, [array + ecx*4]    ; sum += array[index]
    inc     ecx
    jmp     range_sum_loop
range_sum_done:

    ; 5. Output the result
    mov     ebx, eax                ; save sum in EBX
    mov     eax, result_msg
    call    print_string
    mov     eax, ebx
    call    print_int
    call    print_nl
    jmp     end_program

invalid_range:
    mov     eax, err_range
    call    print_string
    call    print_nl

end_program:
    popa
    mov     eax, 0
    ret