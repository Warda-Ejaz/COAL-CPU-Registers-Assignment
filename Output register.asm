
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.DATA
NUM1 DB 20H
NUM2 DB 04H
QUO  DB ?
REM  DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM1
    MOV BL, NUM2
    DIV BL            ; AL = Quotient, AH = Remainder

    MOV QUO, AL       ; Output register (Quotient)
    MOV REM, AH       ; Output register (Remainder)

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN; add your code here

ret




