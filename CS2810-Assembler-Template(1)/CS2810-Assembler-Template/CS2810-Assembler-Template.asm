INCLUDE Irvine32.inc

.data
semester      db "CS2810 Fall Semester 2024", 0
assignment    db "Assembler Assignment #2", 0
studentName   db "Kevin Bell", 0
prompt        db "Enter FAT16 file time in hex format: ", 0
displayTime   dw 0, 0
errorMsg      db "Error: Invalid time entered!", 0

.code
WriteColon PROC
    mov al, ':'  ; ASCII value for colon
    call WriteChar
    ret
WriteColon ENDP

main PROC
    call Clrscr

    mov dh, 7
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET semester
    call WriteString

    mov dh, 8
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET assignment
    call WriteString

    mov dh, 9
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET studentName
    call WriteString

    mov dh, 11
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET prompt
    call WriteString

    call ReadHex
    xchg ah, al  ; Swap AH and AL to reverse the byte order
    mov word ptr [displayTime], ax

    mov ax, word ptr [displayTime]

    mov cx, ax
    and cx, 0F800h
    shr cx, 11
    cmp cx, 24
    jae error
    mov dh, 12
    mov dl, 20
    call Gotoxy
    mov ax, cx
    call WriteDec
    call WriteColon

    mov ax, word ptr [displayTime]
    mov cx, ax
    and cx, 07E0h
    shr cx, 5
    cmp cx, 60
    jae error
    mov dh, 12
    mov dl, 23
    call Gotoxy
    mov ax, cx
    call WriteDec
    call WriteColon

    mov ax, word ptr [displayTime]
    and ax, 1Fh
    shl ax, 1
    cmp ax, 60
    jae error
    mov dh, 12
    mov dl, 26
    call Gotoxy
    call WriteDec

    exit

error:
    mov dh, 13
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET errorMsg
    call WriteString
    exit

main ENDP

END main
