
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.DATA
NUM1 DB 25H
RESULT DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM1      ; Load value from memory into AL (Input Register)
    MOV RESULT, AL    ; Store it back to memory

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN

ret




