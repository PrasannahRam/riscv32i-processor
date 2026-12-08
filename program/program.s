# RV32I ImmGen Test Program

# I-type
addi x1, x0, 10

# S-type
sw   x1, 16(x2)

# B-type
beq  x1, x2, 8

# U-type
lui  x3, 0x12345

# J-type
jal  x4, 16