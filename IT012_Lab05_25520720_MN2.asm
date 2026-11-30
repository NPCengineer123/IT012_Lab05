# Ma nguon 2 -- thu tuc tier (khong branch, khong label con)
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5             # doc kWh, ket qua o $v0
  syscall

  # >>> dat tham so va goi tier
  add  $a0, $v0, $zero
  jal  tier

  # >>> in "Bac: " roi in ket qua cua tier
  add  $t0, $v0, $zero    # luu tam bac gia vao $t0
  li   $v0, 4
  la   $a0, msg
  syscall

  add  $a0, $t0, $zero
  li   $v0, 1
  syscall

  li   $v0, 10
  syscall

# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:
  # >>> xac dinh bac theo Bang 2 (gia dinh <=50: bac 1, <=100: bac 2, <=200: bac 3, >200: bac 4)
  slti $t0, $a0, 101      # $t0 = 1 neu $a0 < 51 (<= 50), nguoc lai 0
  slti $t1, $a0, 151      # $t1 = 1 neu $a0 < 101 (<= 100), nguoc lai 0
  slti $t2, $a0, 201      # $t2 = 1 neu $a0 < 201 (<= 200), nguoc lai 0

  add  $t3, $t0, $t1      # tong so dieu kien duoc thoa man
  add  $t3, $t3, $t2
  addi $t4, $zero, 4
  sub  $v0, $t4, $t3      # bac = 4-so dieu kien thoa man
  jr   $ra