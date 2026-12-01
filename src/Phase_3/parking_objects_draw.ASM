draw_parked:
 mov bx,si
 shl bx,1
 mov ax,[parkShapes+bx]
 mov [shape],ax
 mov al,[parkColors+si]
 mov [bodyInk],al
 mov bx,si
 shl bx,1
 shl bx,1
 shl bx,1
 mov ax,[obstacles+bx+4]
 shl ax,1
 call size_object
 jmp vehicle_sprite
draw_cone:
 mov ax,4
 call size_object
 mov di,coneProfile
 jmp draw_profile
draw_p:
 mov ax,[spriteX]
 sub ax,4
 cmp ax,0
 jl .done
 cmp ax,310
 jg .done
 mov bx,[spriteY]
 cmp bx,132
 jg .done
 mov si,pmark
 mov dl,27
 jmp label8
.done:
 ret
parkShapes dw 3,2,0
parkColors db 24,25,28
