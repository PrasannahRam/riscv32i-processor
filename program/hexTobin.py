import struct

with open("program.bin", "rb") as f:
    data = f.read()

with open("program.hex", "w") as f:
    for i in range(0, len(data), 4):
        word = data[i:i+4]
        if len(word) == 4:
            value = struct.unpack("<I", word)[0]
            f.write(f"{value:08x}\n")