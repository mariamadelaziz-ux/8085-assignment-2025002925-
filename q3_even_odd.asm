; Name: Mariam Adel Aziz
; Student ID: 2025002925
; Section: 5
; Question: Q3 - Count Even and Odd Numbers

LDA 2500H      ; A = N (array length)
MOV C,A        ; C = loop counter
LXI H,2501H    ; HL points to the first array element
MVI D,00H      ; D = even counter
MVI E,00H      ; E = odd counter

LOOP:
MOV A,M        ; A = current element
ANI 01H        ; test bit 0 (1 = odd, 0 = even)
JNZ ODD_NUM    ; if the result is not zero, the number is odd
INR D          ; even: increment the even counter
JMP NEXT
ODD_NUM:
INR E          ; odd: increment the odd counter
NEXT:
INX H          ; move to the next element
DCR C          ; decrement the counter
JNZ LOOP       ; repeat until C = 0

MOV A,D
STA 2600H      ; store the even count
MOV A,E
STA 2601H      ; store the odd count
HLT