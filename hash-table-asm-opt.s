
.text

format1:
  .string "malloc"

#long HashTable_ASM_OPT_hash(void * table, char * word); 
.globl HashTable_ASM_OPT_hash
HashTable_ASM_OPT_hash:
	# Add your implementation here
#long HashTable_ASM_OPT_lookup(void * table, char * word, long * value);
.globl HashTable_ASM_OPT_lookup
HashTable_ASM_OPT_lookup:
	pushq %rbp
	movq %rsp, %rbp

	# Add your implementation here

  movq %rdi, %r12
  movq %rsi, %r8
  movq %rdx, %rbx
  # call HashTable_ASM_OPT_hash  
  movq  $1, %rax
  #inline hash
while:
  xor %rcx, %rcx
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
  andq $0x1FFFF, %rax
  #inline hash done
  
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
  movq %r8, %rsi
  xor %rax, %rax
  # call strcmp
  #inline strcmp
strcmp_while:
  movb (%rdi), %al
  movb (%rsi), %cl
  cmpb %cl, %al
  jne not_equal
  cmpb $0, %cl
  je after_strcmp
  addq $1, %rdi
  addq $1, %rsi
  jmp strcmp_while

not_equal:
  movq $1, %rax
  jmp after_strcmp
  #inline strcmp done
after_strcmp:
  cmpq $0, %rax
  je afterw2

  movq 16(%r14), %r14
  jmp while2

null:
  xor %rax, %rax
  leave
  ret

afterw2:
  addq $8, %r14
  movq (%r14), %r14
  movq %r14, (%rbx)
  movq $1, %rax

	leave
	ret


#long HashTable_ASM_OPT_update(void * table, char * word, long value); 
.globl HashTable_ASM_OPT_update
HashTable_ASM_OPT_update:
	pushq %rbp
	movq %rsp, %rbp

	# Add your implementation here
  movq %rdi, %r12
  movq %rsi, %rbx
  movq %rdx, %r14
  # call HashTable_ASM_OPT_hash
  movq  $1, %rax
  #inline hash
while4:
  xor %rcx, %rcx
  movb (%rsi), %cl
  cmpq $0, %rcx
  je afterwhile4

  imulq $31, %rax
  addq %rcx, %rax

  addq $1, %rsi
  jmp while4

afterwhile4:
  cmpq $0, %rax
  jge pos4
  imulq $-1, %rax

pos4:
  andq $0x1FFFF, %rax
  #inline hash done

  movq %rax, %r13
  movq 56(%r12), %r12
  imulq $24, %r13
  addq %r13, %r12

while3:
  movq %r12, %r15
  movq 16(%r12), %r12
  cmpq $0x00, %r12
  je null2

  
  movq (%r12), %rdi
  movq %rbx, %rsi
  xor %rax, %rax
  # call strcmp

  #inline strcmp
strcmp_while2:
  movb (%rdi), %al
  movb (%rsi), %cl
  cmpb %cl, %al
  jne not_equal2
  cmpb $0, %cl
  je after_strcmp2
  addq $1, %rdi
  addq $1, %rsi
  jmp strcmp_while2

not_equal2:
  movq $1, %rax
  jmp after_strcmp2
  #inline strcmp done
after_strcmp2:
  cmpq $0, %rax
  je zero

  movq 16(%r15), %r12
  jmp while3

zero:
  cmpq $0x00, %r12
  je null2
  addq $8, %r12
  movq %r14, (%r12)
  movq $1, %rax
  leave
  ret

null2:
  movq $24, %rdi
  xor %rax, %rax
  call malloc

  cmpq $0x00, %rax
  je mallocerr

  addq $16, %r15
  movq %rax, (%r15)

  movq %rbx, %rdi
  xor %rax, %rax
  call strdup

  movq (%r15), %rbx
  movq %rax, (%rbx)
  addq $8, %rbx
  movq %r14, (%rbx)
  addq $8, %rbx
  movq $0x00, (%rbx)

  xor %rax, %rax
  leave
  ret

mallocerr:

  movq $format1, %rdi
  xor %rax, %rax
  call perror
  movq $1, %rax
  call exit

  leave
  ret

