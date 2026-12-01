; Plan inset mirrors world footprints. North/up is forward gear.
lot_map:
 BOX 212,20,104,109,1
 BOX 215,23,98,2,4
 WORDS 218,26,lotLabel,6
 BOX 217,37,92,87,3
 BOX 272,55,18,29,27
 BOX 273,56,16,27,3
 WORDS 278,64,pmark,27
 mov di,obstacles
 mov bp,5
.obj:
 mov ax,[di]
 mov bx,[di+2]
 mov cx,[di+4]
 mov dx,[di+6]
 mov si,14
 cmp bp,2
 ja .draw
 mov si,8
.draw:
 call map_rect
 add di,8
 dec bp
 jnz .obj
 mov ax,[px]
 mov bx,[pz]
 mov cx,[halfW]
 mov dx,[halfL]
 mov si,12
 cmp word [sensor],15
 jg .player
 mov si,27
 cmp word [sensor],6
 jg .player
 mov si,13
.player:
 push si
 call map_rect
 pop si
 BOX 300,3,12,8,si
 ret
map_rect:
 sub ax,cx
 sar ax,1
 add ax,263
 push ax
 add bx,dx
 push dx
 mov ax,bx
 mov bx,3
 imul bx
 mov bx,7
 idiv bx
 mov bx,119
 sub bx,ax
 pop ax
 push bx
 mov bx,6
 mul bx
 mov bx,7
 div bx
 mov dx,ax
 pop bx
 pop ax
 jmp rectangle

