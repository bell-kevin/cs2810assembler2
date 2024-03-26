# 
This assignment is designed to give you a first experience in Assembler programming.
You will be using Visual Studio 2019 and Microsoft Assembler (MASM).
You can complete this assignment using the CS computer labs or the CS Athena remote terminal server Links to an external site..
If you plan on completing this on your own computer, you will first need to download the Irvine library for VS 2019, use this library: http://asmirvine.com/gettingStartedVS2019/Irvine.zip

Links to an external site.
You will need to unzip into a folder at C:\Irvine. You must put it in that location. IT WILL NOT WORK OTHERWISE.
In order for the project template to work correctly, the Irvine folder must be at C:\Irvine.
If you're using Athena, the Irvine library has already been installed. 

Important Athena Note:
To prevent the security solutions on Athena from disabling your assembly programs erroneously, you *MUST* keep all of your assembly programs in a folder titled "CS2810" (without the quotes). You can have each be in their own folder from there, but the full path must contain that folder to automatically change the rule-set so that the assembly programs aren't being disabled erroneously. 

At the end of this assignment, upload both your assembler source: CS810-Assembler-Template.ASM and the executable file Project.exe. 
(note that the .asm file is in your project folder and the .exe in the debug folder within the project)

    Download the assignment project template zip
        VS 2019 Template: https://weberstate.box.com/shared/static/aqcol5u8k6utlemjo3ieowvyden1kqn8.zip 

        Links to an external site.
    Unzip the project folder to a location on your hard drive.
    Start Visual Studio and open the downloaded VS solution contained in the project folder.
    When the project has started, open the assembler source code file, CS810-Assembler-Template.ASM
    Modify the program source code to do the following:
    (Basically, you are writing a program to do the FAT16 Root Area time decoding from week 7) 

    Clear the display.
    Display the string "CS2810 {Spring | Summer | Fall} Semester XXXX" on row 7 column 20 of the display.  Replace  {Spring | Summer | Fall} with the appropriate one, and XXXX with the correct year.
    Display the string "Assembler Assignment #2" on row 8, column 20.
    Display your name on row 9, column 20 of the display.
    Prompt the user for FAT16 file time in hex format and allow the user to enter it on row 11, column 20.
    Decode the entered file time and convert it to ASCII for display.
    Display the converted file time on row 12, column 20.
    Thoroughly test your project before submitting. 

-----------------

The Irvine library contains a number of Procs and Macros that simplify I/O in MASM.

On this assignment you will use three of the Procs in the library:
- Clrscr - clears the command window. 
- Gotoxy - positions the cursor at the row and column specified in register sections DH and DL 
- WriteString - displays the string at the address specified in the EDX register. The string must be 0 terminated.
- ReadHex - allows the user to enter a hex value which is converted to binary and placed in EAX

The sample program shows how to call the Procs.
Note that with any Procs that require values to be in registers, the registers MUST be set PRIOR to calling the Proc.

The following MASM instructions will also be used on this assignment.

MOV - the MOV instruction copies from register to register, register to memory and memory to register.
Sample formats are: 
MOV ECX, EAX
MOV word ptr [displayTime], ax

ROR - the Rotate Right command shifts the bits of a register to the right. As bits are shifted out on the right, they rotate around and are placed back into the left. An example is ROR AX,8.

SHR - The Shift Right command shifts the bits of a register to the right. As bits are shifted out to the right, zeros are placed in the left. An example is SHR AX, 11

SHL - The Shift Left command shifts the bits of a register to the left. As bits are shifted out to the left, zeros are brought in on the right. 
The effect of the command SHL AX,1 is that of multiplying the AX register by 2.

DIV - The Divide instruction allows for 8, 16 and 32 bit division. In this assignment you will use AX register as the dividend and use an 8-bit register half as the divisor. After the division, the quotient will be in AL and the remainder in AH.
An example is: DIV BL 
Note that the dividend is not specified. It is always AX for 8-bit division.

ADD - The add instruction does just what it specifies. In this assignment you will use a form of the add wherein a literal is added to a register. Example: ADD AX, 3030h

AND - This instruction performs a bit-by-bit logical AND between a register and a literal with the result of the AND placed in the specified register. It is used to mask (ie. strip out) bits from a register. 
Examples:
AND AX,1111100000000000b 
AND AX,F800h

 

The command window is typically 80 columns (characters) wide and 25 rows (lines) deep.

![p](https://github.com/bell-kevin/cs2810assembler2/blob/main/Capture.PNG)

== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)
