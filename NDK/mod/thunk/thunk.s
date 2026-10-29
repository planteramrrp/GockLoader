.text
.global proxy
.type proxy %function

proxy:
ldr x9, target
ldr x16, handler
                          
stp x29, x30, [sp, #-16]!
mov x29, sp
                          
mov x0, x9
blr x16           
                          
ldp x29, x30, [sp], #16
                          
ldr x16, target
ldr x16, [x16]      
br x16              

.align 3
target:
.quad 0x0
handler:
.quad 0x0
