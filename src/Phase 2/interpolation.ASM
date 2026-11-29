; The renderer reads these snapshots only. Collision and scoring continue
; to use fixed-step world positions. A recycled vehicle snaps offscreen.
remember_positions:
 mov ax,[px]
 mov [previousX],ax
 mov ax,[pz]
 mov [previousZ],ax
 mov si,trafficCars
 mov di,previousGaps
.next:
 mov ax,[si+GAP]
 mov [di],ax
 add si,CAR_SIZE
 add di,2
 cmp si,trafficEnd
 jb .next
 ret
previousX dw 0
previousZ dw 0
previousGaps times (trafficEnd-trafficCars)/CAR_SIZE dw 0
savedGaps times (trafficEnd-trafficCars)/CAR_SIZE dw 0
savedX dw 0
savedZ dw 0
cameraXFraction dw 0
playerZFraction dw 0
gapFractions times (trafficEnd-trafficCars)/CAR_SIZE dw 0
scene_interpolated:
 mov ax,[px]
 mov [savedX],ax
 sub ax,[previousX]
 call interpolate_delta
 mov [cameraXFraction],dx
 add ax,[previousX]
 mov [px],ax
 mov ax,[pz]
 mov [savedZ],ax
 sub ax,[previousZ]
 call interpolate_delta
 mov [playerZFraction],dx
 add ax,[previousZ]
 mov [pz],ax
 xor bx,bx
 mov si,trafficCars
.mix:
 mov ax,[si+GAP]
 mov [savedGaps+bx],ax
 mov word [gapFractions+bx],0
 sub ax,[previousGaps+bx]
 cmp ax,90
 jg .next
 cmp ax,-90
 jl .next
 call interpolate_delta
 mov [gapFractions+bx],dx
 add ax,[previousGaps+bx]
 mov [si+GAP],ax
.next:
 add bx,2
 add si,CAR_SIZE
 cmp si,trafficEnd
 jb .mix
 call scene
 mov ax,[savedX]
 mov [px],ax
 mov ax,[savedZ]
 mov [pz],ax
 xor bx,bx
 mov si,trafficCars
.restore:
 mov ax,[savedGaps+bx]
 mov [si+GAP],ax
 add bx,2
 add si,CAR_SIZE
 cmp si,trafficEnd
 jb .restore
 ret

; Return whole decimetres in AX and the remaining eighths in DX.
interpolate_delta:
 imul word [frameFraction]
 push ax
 mov al,ah
 mov ah,dl
 pop dx
 and dx,00e0h
 mov cl,5
 shr dx,cl
 ret

