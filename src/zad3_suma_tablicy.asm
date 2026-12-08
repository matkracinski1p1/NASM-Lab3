global _start

section .data
    array dq 3, 4, 1, 2, 5

section .bss
    suma resq 1

section .text
_start:
    mov rbx, array         ; Adres biezacego elementu tablicy.
    mov rcx, 5             ; Liczba elementow (licznik petli).
    mov rax, 0             ; Poczatkowa suma rowna 0.

sum_loop:
    mov rdi, rax           ; Pierwszy argument: dotychczasowa suma.
    mov rsi, [rbx]         ; Drugi argument: wartosc biezacego elementu.
    call add_numbers       ; Wynik wraca w rax (rbx i rcx bez zmian).

    add rbx, 8             ; Przejdz do kolejnego elementu (8 bajtow).
    loop sum_loop          ; Zmniejsz rcx i powtorz, jesli rcx != 0.

    mov [suma], rax        ; Zapisz koncowy wynik do zmiennej suma.

    ; Zakoncz program.
    mov rax, 60            ; Numer wywolania exit.
    mov rdi, 0             ; Kod zakonczenia — sukces.
    syscall

; Argumenty:
;   rdi — pierwsza liczba
;   rsi — druga liczba
; Wynik:
;   rax — suma pierwszej i drugiej liczby
add_numbers:
    mov rax, rdi
    add rax, rsi
    ret
