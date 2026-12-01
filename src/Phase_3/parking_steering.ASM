.parksteer:
 cmp word [speed],0
 je .throttle
 mov ax,[handling]
 inc ax
 shr ax,1
 cmp byte [held+75],0
 jne .leftpark
 cmp byte [held+77],0
 je .throttle
 jmp .applypark
.leftpark:
 neg ax
.applypark:
 mov [wheelTurn],ax
