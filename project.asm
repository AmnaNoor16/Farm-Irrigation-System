.MODEL SMALL
.STACK 100H

.DATA
    PROMPT      DB 0DH,0AH,'Enter Soil Status (1=Dry, 0=Moist, Q=Quit): $'
    MSG_DRY     DB 0DH,0AH,'Soil Dry -> LED ON -> Pump ON$'
    MSG_MOIST   DB 0DH,0AH,'Soil Moist -> LED OFF -> Pump OFF$'
    MSG_ERROR   DB 0DH,0AH,'Invalid Input! Enter 1, 0 or Q.$'
    MSG_EXIT    DB 0DH,0AH,'System Shutdown...$'

    SOIL_SENSOR DB ?
    PUMP_STATUS DB 0
    LED_STATUS  DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

MAIN_LOOP:
    CALL NEWLINE
    LEA DX, PROMPT
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    MOV SOIL_SENSOR, AL

    CMP AL, 'Q'
    JE EXIT_PROGRAM

    CMP AL, '1'
    JE DRY_STATE

    CMP AL, '0'
    JE MOIST_STATE

    LEA DX, MSG_ERROR
    MOV AH, 09H
    INT 21H
    JMP MAIN_LOOP

DRY_STATE:
    MOV PUMP_STATUS, 1
    MOV LED_STATUS, 1
    LEA DX, MSG_DRY
    CALL DISPLAY_MSG
    JMP MAIN_LOOP

MOIST_STATE:
    MOV PUMP_STATUS, 0
    MOV LED_STATUS, 0
    LEA DX, MSG_MOIST
    CALL DISPLAY_MSG
    JMP MAIN_LOOP

EXIT_PROGRAM:
    LEA DX, MSG_EXIT
    MOV AH, 09H
    INT 21H
    MOV AH, 4CH
    INT 21H

MAIN ENDP

; ---------------- SUBROUTINES ----------------
DISPLAY_MSG PROC
    MOV AH, 09H
    INT 21H
    RET
DISPLAY_MSG ENDP

NEWLINE PROC
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    RET
NEWLINE ENDP

END MAIN





