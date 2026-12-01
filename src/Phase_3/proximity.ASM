; Exact clearance for axis-aligned footprints. Side and end gaps form
; the legs of a right triangle when the nearest point is a corner.
proximity:
 mov ax,90
 sub ax,[px]
 sub ax,[halfW]
 mov [sensor],ax
 mov ax,90
 add ax,[px]
 sub ax,[halfW]
 call nearer
 mov ax,[pz]
 add ax,12
 sub ax,[halfL]
 call nearer
 mov ax,190
 sub ax,[pz]
 sub ax,[halfL]
 call nearer
 mov si,obstacles
 mov cx,5
.object:
 mov ax,[px]
 sub ax,[si]
 jge .xabs
 neg ax
.xabs:
 sub ax,[halfW]
 sub ax,[si+4]
 jns .xgap
 xor ax,ax
.xgap:
 mul ax
 mov bx,ax
 mov ax,[pz]
 sub ax,[si+2]
 jge .zabs
 neg ax
.zabs:
 sub ax,[halfL]
 sub ax,[si+6]
 jns .zgap
 xor ax,ax
.zgap:
 mul ax
 add bx,ax
 ; Integer square root rounded upward: only contact gives zero.
 xor ax,ax
.sqrt:
 push ax
 mul ax
 cmp ax,bx
 pop ax
 jae .found
 inc ax
 jmp .sqrt
.found:
 call nearer
 add si,8
 loop .object
 ret
nearer:
 cmp ax,[sensor]
 jge .done
 mov [sensor],ax
.done:
 ret

%include "src/phase_2_driving/traffic_layout.ASM"
; Three cars flank the bay/access aisle. Last two footprints are cones.
obstacles dw -42,116,10,21, 0,118,9,21, 72,120,10,23, -28,54,2,2, 60,62,2,2
