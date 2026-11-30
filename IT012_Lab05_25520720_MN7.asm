# Ma nguon 7 -- sum2: $v0 = tier($a0) + tier($a1)
sum2:
  addi $sp, $sp, -12
  sw   $ra, 8($sp)
  sw   $s0, 4($sp)
  sw   $s1, 0($sp)

  add  $s1, $a1, $zero      # giu tham so thu hai trong $s1
  jal  tier                 # $v0 = tier($a0)
  add  $s0, $v0, $zero      # giu ket qua lan 1 trong $s0

  add  $a0, $s1, $zero      # truyen tham so thu hai vao $a0
  jal  tier                 # $v0 = tier(tham so 2)
  add  $v0, $s0, $v0        # $v0 = tier(a0) + tier(a1)

  lw   $s1, 0($sp)
  lw   $s0, 4($sp)
  lw   $ra, 8($sp)
  addi $sp, $sp, 12
  jr   $ra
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