INCLUDE Irvine32.inc
.data
; Data for the semester, assignment, and student name
semester db "CS2810 Spring Semester 2024", 0
assignment db "Assembler Assignment #2", 0
studentName db "Kevin Bell", 0
fileTime dw 0 ; File time in FAT16 format
displayTime dw 0 ; Time to display

.code
main PROC
    call Clrscr ; Clear the display

    ; Display the semester string
    mov dh, 7 ; Row number
    mov dl, 20 ; Column number
    call Gotoxy ; Position the cursor
    mov edx, OFFSET semester ; Load the address of the semester string
    call WriteString ; Output the string to the terminal

    ; Display the assignment string
    mov dh, 8 ; Row number
    mov dl, 20 ; Column number
    call Gotoxy ; Position the cursor
    mov edx, OFFSET assignment ; Load the address of the assignment string
    call WriteString ; Output the string to the terminal

    ; Display the student name string
    mov dh, 9 ; Row number
    mov dl, 20 ; Column number
    call Gotoxy ; Position the cursor
    mov edx, OFFSET studentName ; Load the address of the name string
    call WriteString ; Output the string to the terminal

    ; Prompt the user for FAT16 file time in hex format
    mov dh, 11 ; Row number
    mov dl, 20 ; Column number
    call Gotoxy ; Position the cursor
    call ReadHex ; Read the hex input from the user
    mov fileTime, ax ; Store the input in fileTime

    ; Decode the entered file time and convert it to ASCII for display
    mov ax, fileTime ; Load the file time
    shr ax, 11 ; Shift right to get the hours
    mov bx, 000011111b ; Move the immediate value to a register
    and ax, bx ; Perform the AND operation
    add ax, 3030h ; Convert to ASCII
    mov displayTime, ax ; Store the result in displayTime

    ; Display the converted file time
    mov dh, 12 ; Row number
    mov dl, 20 ; Column number
    call Gotoxy ; Position the cursor
    mov ax, displayTime ; Load the display time
    call WriteDec ; Output the time to the terminal

    exit
main ENDP
END main
