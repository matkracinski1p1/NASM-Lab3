global _start

section .data
    array1 dq 3, 4, 1, 2, 5
    array2 dq 1, 2, 3, 4, 5

section .bss
    result_array resq 5

section .text
_start:
    mov rdi, array1
    mov rsi, array2
    mov rdx, result_array
    mov rcx, 5
    call add_arrays

    ; Zakoncz program.
    mov rax, 60            ; Numer wywolania exit.
    mov rdi, 0             ; Kod zakonczenia — sukces.
    syscall

; Argumenty:
;   rdi — adres pierwszej tablicy
;   rsi — adres drugiej tablicy
;   rdx — adres tablicy wynikowej
;   rcx — liczba elementow
add_arrays:
    cmp rcx, 0             ; Jesli liczba elementow == 0, zakoncz od razu.
    je .done

.loop:
    mov rax, [rdi]         ; Odczytaj element z pierwszej tablicy.
    add rax, [rsi]         ; Dodaj element z drugiej tablicy.
    mov [rdx], rax         ; Zapisz wynik do tablicy wynikowej.

    add rdi, 8             ; Przejdz do kolejnego elementu (8 bajtow).
    add rsi, 8
    add rdx, 8
    loop .loop             ; Zmniejsz rcx i powtorz, jesli rcx != 0.

.done:
    ret
