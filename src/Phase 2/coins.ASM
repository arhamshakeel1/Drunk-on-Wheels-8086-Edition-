; World-fixed pickups, one award per coin per run. Coordinates are dm.
%define COIN_VALUE 25
coins dw 0,450, -36,1220, 36,2030, 0,2810, 36,3640, -36,4460
      dw 0,5320, -36,6140, 36,6980, 0,7860, -36,8730, 36,9570
coinCount equ ($-coins)/4
coinTaken times coinCount db 0
coinScore dw 0
pickupFlash dw 0
collect_coins:
 cmp word [pickupFlash],0
 je .scan
 dec word [pickupFlash]
.scan:
 cmp word [flash],15          ; impact tick owns the feedback and penalty
 jne short .dash_continue_690
 jmp near .done
.dash_continue_690:
 mov di,0
 mov si,coins
.loop:
 cmp byte [coinTaken+di],0
 je short .dash_continue_695
 jmp near .next
.dash_continue_695:
 mov ax,[oldZ]
 mov bx,[pz]
 cmp ax,bx
 jle .ordered
 xchg ax,bx
.ordered:
 sub ax,[halfL]
 add bx,[halfL]
 cmp [si+2],ax
 jge short .polish_continue_740
 jmp near .next
.polish_continue_740:
 cmp [si+2],bx
 jg .next
 mov ax,[px]
 sub ax,[si]
 jns .side
 neg ax
.side:
 sub ax,2
 cmp ax,[halfW]
 jg .next
 mov byte [coinTaken+di],1
 add word [coinScore],COIN_VALUE
 mov word [pickupFlash],16
 mov al,14
 call sound_event
.next:
 add si,4
 inc di
 cmp di,coinCount
 jae short .dash_continue_725
 jmp near .loop
.dash_continue_725:
.done:
 ret
queue_coins:
 xor di,di
 mov bp,coins
.loop:
 cmp byte [coinTaken+di],0
 jne .next
 mov ax,[ds:bp]
 mov bx,[ds:bp+2]
 sub bx,[pz]
 mov cx,7
 xor dx,dx
 call enqueue
.next:
 add bp,4
 inc di
 cmp di,coinCount
 jb .loop
 ret
draw_coin:
 mov ax,8
 call size_object
 cmp word [farBlend],0
 jne .hidden
 mov di,coinModel
 jmp draw_profile
.hidden:
 ret
coinModel:
 db -7,46,14,3,21, -12,43,24,3,9, -16,40,32,17,9
 db -12,23,24,4,10, -7,19,14,3,10, -12,40,24,15,27
 db -8,39,2,11,21, -5,38,10,2,21, -2,38,4,11,21
 db -5,29,10,2,21,127

