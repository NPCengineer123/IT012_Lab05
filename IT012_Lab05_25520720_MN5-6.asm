# Ma nguon 5
.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"

.text
.globl main
main:
  li   $s0, 111             # gia tri kiem tra bao toan $s0
  li   $s2, 222             # gia tri kiem tra bao toan $s2

  la   $a0, reading         # $a0 = dia chi mang reading
  li   $a1, 12              # $a1 = so thang
  jal  year_report          # $v0 = tong dien nang ca nam

  add  $t0, $v0, $zero      # giu tong dien nang truoc khi syscall
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

#Ma nguon 6
#   tinh tung thang, nho print_line in tung dong, tra ve $v0 = tong dien nang
year_report:
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)

  add  $s0, $a0, $zero      # $s0 = dia chi reading
  add  $s4, $a1, $zero      # $s4 = so thang n
  li   $s1, 0               # $s1 = tong dien nang
  li   $s2, 0               # $s2 = i = 0

Loop:
  beq  $s2, $s4, Done

  sll  $t0, $s2, 2          # $t0 = i * 4
  add  $t1, $s0, $t0        # dia chi reading[i]
  lw   $a0, 0($t1)          # $a0 = reading[i]
  lw   $a1, 4($t1)          # $a1 = reading[i+1]
  jal  usage                # $v0 = dien nang thang i

  add  $s3, $v0, $zero      # $s3 = dien nang thang i (giu qua jal tier)
  add  $s1, $s1, $s3        # tong += dien nang thang i

  add  $a0, $s3, $zero      # $a0 = dien nang
  jal  tier                 # $v0 = bac
  add  $a2, $v0, $zero      # $a2 = bac
  addi $a0, $s2, 1          # $a0 = thang (1..12)
  add  $a1, $s3, $zero      # $a1 = dien nang
  jal  print_line           # print_line chiu trach nhiem in dong nay

  addi $s2, $s2, 1          # i += 1
  j    Loop

Done:
  add  $v0, $s1, $zero      # tra ve tong dien nang o $v0

  lw   $s4, 0($sp)
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24
  jr   $ra

# usage: $a0 = chi so dau, $a1 = chi so cuoi -> $v0 = dien nang
usage:
  sub  $v0, $a1, $a0
  jr   $ra

# tier: $a0 = dien nang -> $v0 = bac gia (1..4)
tier:
  slti $t0, $a0, 101
  slti $t1, $a0, 151
  slti $t2, $a0, 201
  add  $t3, $t0, $t1
  add  $t3, $t3, $t2
  addi $t4, $zero, 4
  sub  $v0, $t4, $t3
  jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra