traffic_init:
 mov word [trafficHead],trafficCars
 mov word [pattern],0
 mov di,trafficCars
 mov ax,450
.init:
 mov [di+GAP],ax
 push ax
 call traffic_spawn
 pop ax
 add ax,520
 add di,CAR_SIZE
 cmp di,trafficEnd
 jb .init
 ret
traffic_spawn:
 mov bx,[pattern]
 xor ax,ax
 mov al,[trafficPaint+bx]
 mov [di+PAINTID],ax
 mov al,[roadLanes+bx]
 cbw
 mov [di+WORLDX],ax
 xor ax,ax
 mov al,[roadTypes+bx]
 mov [di+KIND],ax
 shl ax,1
 mov bx,ax
 mov ax,[widths+bx]
 mov [di+WIDE],ax
 mov ax,[lengths+bx]
 mov [di+LONGIT],ax
 mov ax,[trafficSteps+bx]
 mov [di+FORWARD_STEP],ax
 mov word [di+TOUCHED],0
 inc word [pattern]
 and word [pattern],15
 ret
next_slot:
 add di,CAR_SIZE
 cmp di,trafficEnd
 jb .done
 mov di,trafficCars
.done:
 ret
traffic_tick:
 mov di,[trafficHead]
 mov bp,5
 mov bx,-1000
.move:
 mov ax,[di+FORWARD_STEP]
 sub ax,[stepZ]
 add [di+GAP],ax
 ; A following vehicle may slow down to preserve a visible escape gap.
 cmp [di+GAP],bx
 jge .spacing
 mov [di+GAP],bx
.spacing:
 mov bx,[di+GAP]
 add bx,330
 cmp word [di+TOUCHED],0
 je short .view_continue_603
 jmp near .next
.view_continue_603:
 mov ax,[di+GAP]
 or ax,ax
 jns .front
 neg ax
.front:
 sub ax,[di+LONGIT]
 cmp ax,[halfL]
 jle short .view_continue_611
 jmp near .next
.view_continue_611:
 mov ax,[px]
 sub ax,[di+WORLDX]
 jns .side
 neg ax
.side:
 sub ax,[di+WIDE]
 cmp ax,[halfW]
 jle short .polish_continue_879
 jmp near .next
.polish_continue_879:
 mov word [di+TOUCHED],1
 add word [penalty],50
 mov word [speed],0
 mov word [travelFrac],0
 mov word [flash],15
 mov ax,[oldZ]
 mov [pz],ax
 ; Undo the player's displacement for every gap, including unprocessed slots.
 push di
 mov di,trafficCars
.undo:
 mov ax,[stepZ]
 add [di+GAP],ax
 add di,CAR_SIZE
 cmp di,trafficEnd
 jb .undo
 pop di
 add bx,ax
 mov al,3
 call sound_event
.next:
 call next_slot
 dec bp
 jz .recycle
 jmp near .move
.recycle:
 mov di,[trafficHead]
 cmp word [di+GAP],-125
 jge .done
 ; BX is one safety interval beyond the tail. Recycle beyond the 300 m visibility limit.
 add bx,70
 cmp bx,3150
 jge .place
 mov bx,3150
.place:
 mov [di+GAP],bx
 call traffic_spawn
 call next_slot
 mov [trafficHead],di
.done:
 ret
trafficHead dw trafficCars
trafficCars times 5*CAR_SIZE db 0
trafficEnd:

