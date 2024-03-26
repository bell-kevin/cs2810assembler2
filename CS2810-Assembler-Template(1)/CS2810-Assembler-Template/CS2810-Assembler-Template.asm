TITLE CS2810 Assembler Template
; Student Name: Kevin Bell
; Assignment Due Date:

INCLUDE Irvine32.inc

.data
; --------- Enter Data Here
semester      db "CS2810 Fall Semester 2024", 0 ; Adjust semester as needed
assignment    db "Assembler Assignment #2", 0
studentName   db "Kevin Bell", 0
prompt        db "Enter FAT16 file time in hex format: ", 0
displayTime   dw 0, 0 ; Reserve space for decoded time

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
    ; (Insert decoding logic here using ROR, SHR, SHL, DIV, ADD, and AND)

    ; Example: Display hours (assuming hours are in bits 15-11 of AX)
    mov dh, 12      ; Row number
    mov dl, 20      ; Column number
    call Gotoxy
    and ax, 0F800h  ; Mask out hours
    shr ax, 11      ; Shift hours to lower bits
    call WriteDec   ; Display hours

    exit
main ENDP

END main
