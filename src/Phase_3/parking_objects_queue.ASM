queue_lot:
 mov ax,35
 mov bx,115
 sub bx,[pz]
 mov cx,6
 xor dx,dx
 call enqueue
 mov di,obstacles
 mov bp,0
.loop:
 mov ax,[di]
 mov bx,[di+2]
 sub bx,[pz]
 sub bx,[di+6]
 mov cx,4
 cmp bp,3
 jb .add
 mov cx,5
.add:
 mov dx,bp
 call enqueue
 add di,8
 inc bp
 cmp bp,5
 jb .loop
 ret
