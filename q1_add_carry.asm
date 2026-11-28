; Name: Mariam Adel Aziz
; Student ID: 2025002925
; Section: 5
; Question: Q1 - 8-Bit Addition with Carry

LDA 2500H      ; A = first number
MOV B,A        ; B = first number
LDA 2501H      ; A = second number
ADD B          ; A = A + B, CY flag is updated
STA 2502H      ; store the 8-bit sum (STA doesn't change flags)
MVI A,00H      ; A = 0 (MVI doesn't change flags, so CY is kept)
ACI 00H        ; A = 0 + 0 + CY, so A = carry (00H or 01H)
STA 2503H      ; store the carry
HLT