savedcmd_memquarry.mod := printf '%s\n'   tcp.o disk.o main.o hash.o deflate.o | awk '!x[$$0]++ { print("./"$$0) }' > memquarry.mod
