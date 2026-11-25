.text
.global proxy
.type proxy %function

proxy:
ldr x16, target
ldr x17, handler

br x17

.align 3
target:
.quad 0x0
handler:
.quad 0x0
