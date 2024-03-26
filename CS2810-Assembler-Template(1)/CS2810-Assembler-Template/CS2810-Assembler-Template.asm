TITLE CS2810 Assembler Template
; Student Name: Kevin Bell
; Assignment Due Date: 31 March 2024

INCLUDE Irvine32.inc

.data
; --------- Enter Data Here
semester      db "CS2810 Fall Semester 2024", 0 ; Adjust semester as needed
assignment    db "Assembler Assignment #2", 0
studentName   db "Kevin Bell", 0
prompt        db "Enter FAT16 file time in hex format: ", 0
displayTime   dw 0, 0 ; Reserve space for decoded time
errorMsg      db "Error: Invalid time entered!", 0

.code
main PROC
; --------- Enter Code Below Here

    call Clrscr     ; Clear the display

    ; Display semester information
    mov dh, 7      ; Row number
    mov dl, 20     ; Column number
    call Gotoxy
    mov edx, OFFSET semester
    call WriteString

    ; Display assignment information
    mov dh, 8
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET assignment
    call WriteString

    ; Display student name
    mov dh, 9
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET studentName
    call WriteString

    ; Prompt for FAT16 file time
    mov dh, 11
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET prompt
    call WriteString

    ; Read hex input from user
    call ReadHex
    mov word ptr [displayTime], ax  ; Store entered time

    ; Decode and display the time
    mov ax, word ptr [displayTime]  ; Load entered time

    ; Extract and display hours
    mov cx, ax      ; Copy time to CX
    and cx, 0F800h  ; Mask out hours
    shr cx, 11      ; Shift hours to lower bits
    cmp cx, 24      ; Compare with 24
    jae error       ; If hours >= 24, jump to error
    mov dh, 12      ; Row number
    mov dl, 20      ; Column number
    call Gotoxy
    mov ax, cx      ; Move hours to AX
    call WriteDec   ; Display hours

    ; Extract and display minutes
    mov ax, word ptr [displayTime]  ; Load original entered time
    mov cx, ax      ; Copy time to CX
    and cx, 07E0h   ; Mask out minutes
    shr cx, 5       ; Shift minutes to lower bits
    cmp cx, 60      ; Compare with 60
    jae error       ; If minutes >= 60, jump to error
    mov dh, 12      ; Row number
    mov dl, 23      ; Column number
    call Gotoxy
    mov ax, cx      ; Move minutes to AX
    call WriteDec   ; Display minutes

    ; Extract and display seconds
    mov ax, word ptr [displayTime]  ; Load original entered time
    and ax, 1Fh     ; Mask out seconds
    shl ax, 1       ; Multiply by 2 to get actual seconds
    cmp ax, 60      ; Compare with 60
    jae error       ; If seconds >= 60, jump to error
    mov dh, 12      ; Row number
    mov dl, 26      ; Column number
    call Gotoxy
    call WriteDec   ; Display seconds

    exit

error:
    ; Display error message
    mov dh, 13      ; Row number
    mov dl, 20      ; Column number
    call Gotoxy
    mov edx, OFFSET errorMsg
    call WriteString
    exit

main ENDP

END main
