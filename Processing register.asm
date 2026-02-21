
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.DATA
NUM1 DB 10H
NUM2 DB 05H
SUM  DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM1      ; Load first number
    MOV BL, NUM2      ; Load second number
    ADD AL, BL        ; Processing in register
    MOV SUM, AL       ; Store result

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN

ret




