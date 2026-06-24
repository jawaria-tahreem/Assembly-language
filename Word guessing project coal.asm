.model small
.stack 100h

.data
secret_word db 'APPLE'     
word_len equ 5

guess_word db '_____','$'   
tries db 10                
correct_count db 0         

prompt db 13,10, 'Guess a letter (A-Z): $'
correct_msg db 13,10, 'Correct!',13,10,'$'
wrong_msg db 13,10, 'Wrong!',13,10,'$'
win_msg db 13,10,'You won! The word was APPLE.',13,10,'$'
lose_msg db 13,10,'Game Over! Out of tries.',13,10,'$'

.code



print_string:
    mov ah, 09h
    int 21h
    ret

print_char:
    mov ah, 02h
    int 21h
    ret

read_char:
    mov ah, 01h
    int 21h
    ret

newline:
    mov ah, 09h
    lea dx, nl
    int 21h
    ret

nl db 13,10,'$'



start:
    mov ax, @data
    mov ds, ax

game_loop:

 
    lea dx, guess_word
    call print_string

    lea dx, prompt
    call print_string

  
    call read_char
    cmp al, 'a'
    jb skip_upper
    cmp al, 'z'
    ja skip_upper
    sub al, 20
skip_upper:


    mov bl, al


    mov si, 0         
    mov di, 0        

check_letters:
    cmp si, word_len
    jge after_check

    mov al, secret_word[si]
    cmp al, bl
    jne next_letter


    mov guess_word[si], bl


    inc di            

 

next_letter:
    inc si
    jmp check_letters

after_check:
    cmp di, 0
    jne correct_guess_msg

    dec tries
    cmp tries, 0
    je game_over
    lea dx, wrong_msg
    call print_string
    jmp game_loop

correct_guess_msg:
    lea dx, correct_msg
    call print_string

 
    mov cx, word_len
    mov si, 0

check_win_loop:
    cmp guess_word[si], '_'
    je game_loop       
    inc si
    loop check_win_loop

    lea dx, win_msg
    call print_string
    jmp end_game

game_over:
    lea dx, lose_msg
    call print_string

end_game:
    mov ah, 4Ch
    int 21h

end start
