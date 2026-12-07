ORG 100H

JMP START


; =====================================================
; DATA
; =====================================================

TITLE1 DB '==============================================',13,10,'$'
TITLE2 DB '              ATM SIMULATION SYSTEM',13,10,'$'
TITLE3 DB '==============================================',13,10,'$'

WELCOME DB '              WELCOME TO ATM',13,10,'$'

PIN_MSG DB 13,10,'Enter 4-Digit PIN: $'
WRONG_PIN DB 13,10,'[ERROR] Incorrect PIN!',13,10,'$'
PIN_OK DB 13,10,'[OK] Login Successful!',13,10,'$'

MENU1 DB 13,10,'+--------------------------------------------+',13,10,'$'
MENU2 DB '|              ATM MAIN MENU                 |',13,10,'$'
MENU3 DB '+--------------------------------------------+',13,10,'$'
M1 DB '|  1. CHECK BALANCE                          |',13,10,'$'
M2 DB '|  2. WITHDRAW CASH                          |',13,10,'$'
M3 DB '|  3. DEPOSIT CASH                           |',13,10,'$'
M4 DB '|  4. MINI STATEMENT                         |',13,10,'$'
M5 DB '|  5. CHANGE PIN                             |',13,10,'$'
M6 DB '|  6. EXIT                                   |',13,10,'$'
MENU4 DB '+--------------------------------------------+',13,10,'$'

CHOICE DB 'Enter your choice: $'

BALMSG DB 13,10,'Current Account Balance: $'

WITHMSG DB 13,10,'Enter amount to withdraw: $'
WITHOK DB 13,10,'[OK] Cash withdrawal successful.',13,10,'$'
NOBAL DB 13,10,'[ERROR] Insufficient balance.',13,10,'$'

DEPMSG DB 13,10,'Enter amount to deposit: $'
DEPOK DB 13,10,'[OK] Cash deposited successfully.',13,10,'$'

STATEMENT DB 13,10,'+--------------------------------------------+',13,10
          DB '|              MINI STATEMENT                |',13,10
          DB '+--------------------------------------------+',13,10
          DB '| Account Type : SAVINGS                     |',13,10
          DB '| Currency     : PKR                         |',13,10
          DB '| Balance      : $'

STATEMENT2 DB ' PKR',13,10
           DB '+--------------------------------------------+',13,10,'$'

PINCHANGE DB 13,10,'Enter new 4-digit PIN: $'
PINCHANGED DB 13,10,'[OK] PIN changed successfully.',13,10,'$'

INVALID DB 13,10,'[ERROR] Invalid choice!',13,10,'$'

GOODBYE DB 13,10
        DB '==============================================',13,10
        DB '        THANK YOU FOR USING OUR ATM',13,10
        DB '==============================================',13,10,'$'

PKR DB ' PKR$'

PIN1 DB '1'
PIN2 DB '2'
PIN3 DB '3'
PIN4 DB '4'

BALANCE DW 50000


; =====================================================
; START
; =====================================================

START:

    MOV AX,CS
    MOV DS,AX

    ; Light blue screen
    MOV AX,0600H
    MOV BH,9FH
    MOV CX,0000H
    MOV DX,184FH
    INT 10H

    ; Yellow heading
    MOV BL,0EH

    MOV DX,OFFSET TITLE1
    CALL PRINT_COLOR

    MOV DX,OFFSET TITLE2
    CALL PRINT_COLOR

    MOV DX,OFFSET TITLE3
    CALL PRINT_COLOR

    ; White text
    MOV BL,0FH

    MOV DX,OFFSET WELCOME
    CALL PRINT_COLOR


; =====================================================
; LOGIN
; =====================================================

LOGIN:

    MOV DX,OFFSET PIN_MSG
    CALL PRINT

    ; First digit
    MOV AH,01H
    INT 21H

    CMP AL,PIN1
    JNE WRONG


    ; Second digit
    MOV AH,01H
    INT 21H

    CMP AL,PIN2
    JNE WRONG


    ; Third digit
    MOV AH,01H
    INT 21H

    CMP AL,PIN3
    JNE WRONG


    ; Fourth digit
    MOV AH,01H
    INT 21H

    CMP AL,PIN4
    JNE WRONG


    MOV DX,OFFSET PIN_OK
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; WRONG PIN
; =====================================================

WRONG:

    MOV DX,OFFSET WRONG_PIN
    CALL PRINT

    JMP LOGIN


; =====================================================
; MAIN MENU
; =====================================================

MAIN_MENU:

    MOV BL,0EH

    MOV DX,OFFSET MENU1
    CALL PRINT_COLOR

    MOV DX,OFFSET MENU2
    CALL PRINT_COLOR

    MOV DX,OFFSET MENU3
    CALL PRINT_COLOR

    MOV BL,0FH

    MOV DX,OFFSET M1
    CALL PRINT

    MOV DX,OFFSET M2
    CALL PRINT

    MOV DX,OFFSET M3
    CALL PRINT

    MOV DX,OFFSET M4
    CALL PRINT

    MOV DX,OFFSET M5
    CALL PRINT

    MOV DX,OFFSET M6
    CALL PRINT

    MOV BL,0EH

    MOV DX,OFFSET MENU4
    CALL PRINT_COLOR

    MOV BL,0FH

    MOV DX,OFFSET CHOICE
    CALL PRINT

    MOV AH,01H
    INT 21H


    CMP AL,'1'
    JE BALANCE_SCREEN

    CMP AL,'2'
    JE WITHDRAW

    CMP AL,'3'
    JE DEPOSIT

    CMP AL,'4'
    JE STATEMENT_SCREEN

    CMP AL,'5'
    JE CHANGE_PIN

    CMP AL,'6'
    JE EXIT


    JMP INVALID_CHOICE


; =====================================================
; CHECK BALANCE
; =====================================================

BALANCE_SCREEN:

    MOV DX,OFFSET BALMSG
    CALL PRINT

    MOV AX,BALANCE
    CALL PRINT_NUMBER

    MOV DX,OFFSET PKR
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; WITHDRAW
; =====================================================

WITHDRAW:

    MOV DX,OFFSET WITHMSG
    CALL PRINT

    CALL READ_NUMBER

    CMP AX,0
    JE MAIN_MENU

    CMP AX,BALANCE
    JA INSUFFICIENT

    SUB BALANCE,AX

    MOV DX,OFFSET WITHOK
    CALL PRINT

    MOV DX,OFFSET BALMSG
    CALL PRINT

    MOV AX,BALANCE
    CALL PRINT_NUMBER

    MOV DX,OFFSET PKR
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; INSUFFICIENT BALANCE
; =====================================================

INSUFFICIENT:

    MOV DX,OFFSET NOBAL
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; DEPOSIT
; =====================================================

DEPOSIT:

    MOV DX,OFFSET DEPMSG
    CALL PRINT

    CALL READ_NUMBER

    CMP AX,0
    JE MAIN_MENU

    ADD BALANCE,AX

    MOV DX,OFFSET DEPOK
    CALL PRINT

    MOV DX,OFFSET BALMSG
    CALL PRINT

    MOV AX,BALANCE
    CALL PRINT_NUMBER

    MOV DX,OFFSET PKR
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; MINI STATEMENT
; =====================================================

STATEMENT_SCREEN:

    MOV DX,OFFSET STATEMENT
    CALL PRINT

    MOV AX,BALANCE
    CALL PRINT_NUMBER

    MOV DX,OFFSET STATEMENT2
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; CHANGE PIN
; =====================================================

CHANGE_PIN:

    MOV DX,OFFSET PINCHANGE
    CALL PRINT


    ; New PIN digit 1
    MOV AH,01H
    INT 21H
    MOV PIN1,AL


    ; New PIN digit 2
    MOV AH,01H
    INT 21H
    MOV PIN2,AL


    ; New PIN digit 3
    MOV AH,01H
    INT 21H
    MOV PIN3,AL


    ; New PIN digit 4
    MOV AH,01H
    INT 21H
    MOV PIN4,AL


    MOV DX,OFFSET PINCHANGED
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; INVALID CHOICE
; =====================================================

INVALID_CHOICE:

    MOV DX,OFFSET INVALID
    CALL PRINT

    JMP MAIN_MENU


; =====================================================
; READ NUMBER
; =====================================================

READ_NUMBER:

    XOR BX,BX


READ_LOOP:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JE READ_DONE

    CMP AL,'0'
    JB READ_LOOP

    CMP AL,'9'
    JA READ_LOOP

    SUB AL,'0'

    XOR AH,AH

    PUSH AX

    MOV AX,BX
    MOV DX,10
    MUL DX

    MOV BX,AX

    POP AX

    ADD BX,AX

    JMP READ_LOOP


READ_DONE:

    MOV AX,BX

    RET


; =====================================================
; PRINT NUMBER
; =====================================================

PRINT_NUMBER:

    CMP AX,0
    JNE CONVERT

    MOV DL,'0'
    MOV AH,02H
    INT 21H

    RET


CONVERT:

    XOR CX,CX
    MOV BX,10


DIVIDE:

    XOR DX,DX
    DIV BX

    PUSH DX

    INC CX

    CMP AX,0
    JNE DIVIDE


PRINT_DIGIT:

    POP DX

    ADD DL,'0'

    MOV AH,02H
    INT 21H

    LOOP PRINT_DIGIT

    RET


; =====================================================
; PRINT STRING
; =====================================================

PRINT:

    MOV AH,09H
    INT 21H

    RET


; =====================================================
; PRINT COLORED STRING
; DS:DX = string
; BL = color
; =====================================================

PRINT_COLOR:

    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI

    MOV SI,DX


COLOR_LOOP:

    MOV AL,[SI]

    CMP AL,'$'
    JE COLOR_DONE

    MOV AH,0EH
    MOV BH,00H
    INT 10H

    INC SI

    JMP COLOR_LOOP


COLOR_DONE:

    POP SI
    POP DX
    POP CX
    POP BX
    POP AX

    RET


; =====================================================
; EXIT
; =====================================================

EXIT:

    MOV DX,OFFSET GOODBYE
    CALL PRINT

    MOV AH,4CH
    INT 21H