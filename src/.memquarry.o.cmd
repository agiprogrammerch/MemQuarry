savedcmd_memquarry.o := x86_64-linux-gnu-ld -m elf_x86_64 -z noexecstack --no-warn-rwx-segments   -r -o memquarry.o @memquarry.mod  ; /usr/src/linux-headers-7.1.5+kali-amd64/tools/objtool/objtool --hacks=jump_label --hacks=noinstr --hacks=skylake --ibt --orc --retpoline --rethunk --sls --static-call --uaccess --prefix=16  --link  --module memquarry.o

memquarry.o: $(wildcard /usr/src/linux-headers-7.1.5+kali-amd64/tools/objtool/objtool)
