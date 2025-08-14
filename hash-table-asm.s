
.text

format1:
  .string "malloc"

#long HashTable_ASM_hash(void * table, char * word); 
.globl HashTable_ASM_hash
HashTable_ASM_hash:
	pushq %rbp
	movq %rsp, %rbp

	# Add your implementation here
  movq $1, %rax

while:
  movq $0, %rcx
  movb (%rsi), %cl
  cmpq $0, %rcx
  je afterwhile

  imulq $31, %rax
  addq %rcx, %rax

  addq $1, %rsi
  jmp while

afterwhile:
  cmpq $0, %rax
  jge pos
  imulq $-1, %rax

pos:
  movq $0, %rdx
  movq 48(%rdi), %rcx
  divq %rcx
  movq %rdx, %rax

	leave
	ret

#long HashTable_ASM_lookup(void * table, char * word, long * value);
.globl HashTable_ASM_lookup
HashTable_ASM_lookup:
	pushq %rbp
	movq %rsp, %rbp

	# Add your implementation here

  pushq %rdx
  pushq %rsi
  movq %rdi, %rdi
  movq %rsi, %rsi
  movq $0, %rax
  call HashTable_ASM_hash

  popq %rsi
  movq %rdi, %r12
  movq %rax, %r13
  movq 56(%r12), %r14
  movq %r13, %r15
  imulq $24, %r15
  addq %r15, %r14
  addq $16, %r14
  movq (%r14), %r14

while2:
  cmpq $0x0, %r14
  je null
  movq (%r14), %rdi
  movq %rsi, %rsi
  movq $0, %rax
  call strcmp

  cmpq $0, %rax
  je afterw2

  movq 16(%r14), %r14
  jmp while2

null:
  movq $0, %rax
  leave
  ret

afterw2:
  movq $0, %rbx
  popq %rdx
  addq $8, %r14
  movq (%r14), %r14
  movq %r14, (%rdx)
  movq $1, %rax

	leave
	ret


#long HashTable_ASM_update(void * table, char * word, long value); 
.globl HashTable_ASM_update
HashTable_ASM_update:
	pushq %rbp
	movq %rsp, %rbp

	# Add your implementation here
  movq %rdi, %r12
  movq %rdx, %r14
  pushq %rdx
  pushq %rsi

  movq %rdi, %rdi
  movq %rsi, %rsi
  movq $0, %rax
  call HashTable_ASM_hash

  popq %rsi
  popq %rdx

  movq %rax, %r13
  movq 56(%r12), %r12
  imulq $24, %r13
  addq %r13, %r12

while3:
  movq %r12, %r15
  movq 16(%r12), %r12
  cmpq $0x00, %r12
  je null2

  pushq %rsi
  pushq %rsi
  pushq %rdi
  pushq %rdx

  movq (%r12), %rdi
  movq %rsi, %rsi
  movq $0, %rax
  call strcmp
  
  popq %rdx
  popq %rdi
  popq %rsi
  popq %rsi

  cmpq $0, %rax
  je zero

  movq 16(%r15), %r12
  jmp while3

zero:
  cmpq $0x00, %r12
  je null2
  addq $8, %r12
  movq %rdx, (%r12)
  movq $1, %rax
  leave
  ret

null2:
  pushq %rdi
  pushq %rdi
  pushq %rsi
  pushq %rdx

  movq $24, %rdi
  movq $0, %rax
  call malloc

  popq %rdx
  popq %rsi
  popq %rdi
  popq %rdi

  cmpq $0x00, %rax
  je mallocerr

  addq $16, %r15
  movq %rax, (%r15)
  movq %rax, %rbx
  
  pushq %rdi
  pushq %rdi
  pushq %rsi
  pushq %rdx

  movq %rsi, %rdi
  movq $0, %rax
  call strdup

  popq %rdx
  popq %rsi
  popq %rdi
  popq %rdi

  movq %rax, (%rbx)
  addq $8, %rbx
  movq %rdx, (%rbx)
  addq $8, %rbx
  movq $0x00, (%rbx)

  movq $0, %rax
  leave
  ret

mallocerr:
  pushq %rdi
  pushq %rdi
  pushq %rsi
  pushq %rdx

  movq $format1, %rdi
  movq $0, %rax
  call perror

  popq %rdx
  popq %rsi
  popq %rdi
  popq %rdi

  movq $1, %rax
  call exit

  leave
  ret


