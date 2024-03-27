TITLE CS2810 Assembler Template
; Student Name: Kevin Bell
; Assignment Due Date: 31 March 2024

INCLUDE Irvine32.inc
.data
;--------- Enter Data Here
vSemester byte "Spring Semester 2024",0
vAssignment byte "Assembler Assignment #2",0
vName byte "Kevin Bell",0 ; Change this to your name
vPrompt byte "Enter FAT16 file time in hex format: ",0
vTimeField byte "--:--:--",0

.code
main PROC
;--------- Enter Code Below Here
call ClrScr

;-- Displays Semester to console
mov dh, 7
mov dl, 20
call gotoxy
mov edx, offset vSemester
call WriteString

;-- Displays Assignment to console
mov dh, 8
mov dl, 20
call gotoxy
mov edx, offset vAssignment
call WriteString

;-- Displays Name to console
mov dh, 9
mov dl, 20
call gotoxy
mov edx, offset vName
call WriteString

;-- Displays prompt to console
mov dh, 11
mov dl, 20
call gotoxy
mov edx, offset vPrompt
call WriteString

;-- Reads prompt
call ReadHex

;-- Little Endian Translation
ROR ax, 8

;-- Stores data in 'ecx'
mov ecx, eax

;-- Translates hour
AND ax, 1111100000000000b
SHR ax, 11
MOV bh, 10
DIV bh
ADD ax, 3030h

;-- Writes hour to 'vTimeField'
mov word ptr [vTimeField+0], ax

;-- Restores 'eax' back to Little Endian Translation
mov eax, ecx

;-- Translates minute
AND ax, 0000011111100000b ; Mask out hours
SHR ax, 5
MOV bh, 10
DIV bh
ADD ax, 3030h

;-- Writes minute to 'vTimeField'
mov word ptr [vTimeField+3], ax

;-- Restores 'eax' back to Little Endian Translation
mov eax, ecx

;-- Translates second
AND ax, 0000000000011111b ; Mask out minutes
SHL ax, 1 ; Multiply seconds by 2
MOV bh, 10
DIV bh
ADD ax, 3030h

;-- Writes second to 'vTimeField'
mov word ptr [vTimeField+6], ax

;-- Displays 'vTimeField' to console
mov dh, 12
mov dl, 20
call gotoxy
mov edx, offset vTimeField
call WriteString

xor ecx, ecx
call ReadChar

exit
main ENDP

END main
