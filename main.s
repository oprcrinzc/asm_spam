section .bss
  inBuffer resb 100
section .data
  wtext db "enter: "
  wtext_l equ $ - wtext
  wtextA db "X"
  wtextA_l equ $ - wtextA
  count dd 0
  tar dd 0
  newline db 0xA
section .text
global _start

_start:
  mov eax, 4
  mov ebx, 1
  mov ecx, wtext
  mov edx, wtext_l
  int 0x80

  call _rec

_headL:
  mov eax, [count]
  cdq
  mov ecx, 10
  idiv ecx
  cmp edx, 0
  je _nlineJ
_ned:
  mov eax, 4
  mov ebx, 1
  mov ecx, wtextA
  mov edx, wtextA_l
  int 0x80

  mov eax, [count]
  inc eax
  mov [count], eax

  cmp eax, [tar]
  jl _headL
  call _exit

_conv:  
  mov esi, inBuffer
  xor eax, eax

_nchar:  
  movzx ecx, byte [esi]
  cmp ecx, 10
  je _done
  sub ecx, "0"
  imul eax, eax, 10
  add eax, ecx
  inc esi
  jmp _nchar

_done:
  mov [tar], eax
  jmp _headL

_exit:
  call _nline
  mov eax, 1
  xor ebx, ebx
  int 0x80

_rec:
  mov eax, 3
  mov ebx, 0
  mov ecx, inBuffer
  mov edx, 100
  int 0x80
  jmp _conv

_nlineJ:
  call _nline
  jmp _ned
_nline:
  mov eax, 4
  mov ebx, 1
  mov ecx, newline
  mov edx, 1
  int 0x80
  ret	
