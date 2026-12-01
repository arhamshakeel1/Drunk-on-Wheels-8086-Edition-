.parking:
 mov ax,[stepZ]
 imul word [wheelTurn]
 add ax,[lateralFrac]
 cwd
 mov bx,4
 idiv bx
 mov [lateralFrac],dx
 add [px],ax
 mov ax,[stepZ]
 or ax,ax
 jns .odometer
 neg ax
.odometer:
 add [parkOdo],ax
 jnc .clearance
 mov word [parkOdo],65535
.clearance:
 call proximity
 cmp word [sensor],0
 jg .bay
 mov ax,[oldX]
 mov [px],ax
 mov ax,[oldZ]
 mov [pz],ax
 mov word [speed],0
 mov word [flash],12
 mov byte [reason],3
 jmp finish
.bay:
 cmp word [speed],0
 je short .polish_continue_537
 jmp near .done
.polish_continue_537:
 mov ax,[px]
 sub ax,[halfW]
 cmp ax,18
 jge short .polish_continue_541
 jmp near .done
.polish_continue_541:
 mov ax,[px]
 add ax,[halfW]
 cmp ax,52
 jg .done
 mov ax,[pz]
 sub ax,[halfL]
 cmp ax,83
 jl .done
 mov ax,[pz]
 add ax,[halfL]
 cmp ax,151
 jg .done
 mov word [score],500
