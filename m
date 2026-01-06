From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Tue, 06 Jan 2026 15:37:09 +0000
Message-ID: <459002.c3715165775@nixpkgs.nixlore.dev>
In-Reply-To: <459002@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#issuecomment-3715165775
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459002 --package minimal-bootstrap`
Commit: `f2d79303957db2f5fe9262913a9b69b436ba25f2`

---
### `x86_64-linux`

  :white_check_mark: 129 packages built:

- minimal-bootstrap.bash
- minimal-bootstrap.bash-static
- minimal-bootstrap.bash_2_05
- minimal-bootstrap.binutils
- minimal-bootstrap.binutils-static
- minimal-bootstrap.bison
- minimal-bootstrap.busybox-static
- minimal-bootstrap.bzip2
- minimal-bootstrap.bzip2-static
- minimal-bootstrap.coreutils
- minimal-bootstrap.coreutils-musl
- minimal-bootstrap.coreutils-static
- minimal-bootstrap.diffutils
- minimal-bootstrap.diffutils-static
- minimal-bootstrap.findutils
- minimal-bootstrap.findutils-static
- minimal-bootstrap.gawk
- minimal-bootstrap.gawk-mes
- minimal-bootstrap.gawk-static
- minimal-bootstrap.gcc-latest
- minimal-bootstrap.gcc46
- minimal-bootstrap.gcc46-cxx
- minimal-bootstrap.gcc8
- minimal-bootstrap.glibc
- minimal-bootstrap.gnugrep
- minimal-bootstrap.gnugrep-static
- minimal-bootstrap.gnum4
- minimal-bootstrap.gnumake
- minimal-bootstrap.gnumake-musl
- minimal-bootstrap.gnumake-static
- minimal-bootstrap.gnupatch
- minimal-bootstrap.gnupatch-static
- minimal-bootstrap.gnused
- minimal-bootstrap.gnused-mes
- minimal-bootstrap.gnused-static
- minimal-bootstrap.gnutar
- minimal-bootstrap.gnutar-latest
- minimal-bootstrap.gnutar-musl
- minimal-bootstrap.gnutar-static
- minimal-bootstrap.gzip
- minimal-bootstrap.gzip-static
- minimal-bootstrap.heirloom
- minimal-bootstrap.heirloom-devtools
- minimal-bootstrap.kaem
- minimal-bootstrap.linux-headers
- minimal-bootstrap.ln-boot
- minimal-bootstrap.mes-libc
- minimal-bootstrap.mes.compiler
- minimal-bootstrap.mes.libs
- minimal-bootstrap.mes.nyacc
- minimal-bootstrap.mes.src
- minimal-bootstrap.mes.srcPost
- minimal-bootstrap.mes.srcPost.bin (minimal-bootstrap.mes.srcPost.bin.bin)
- minimal-bootstrap.mescc-tools
- minimal-bootstrap.mescc-tools-extra
- minimal-bootstrap.musl
- minimal-bootstrap.musl11
- minimal-bootstrap.musl11-intermediate
- minimal-bootstrap.patchelf-static
- minimal-bootstrap.python
- minimal-bootstrap.stage0-posix.M1
- minimal-bootstrap.stage0-posix.M2
- minimal-bootstrap.stage0-posix.blood-elf-0
- minimal-bootstrap.stage0-posix.hex0
- minimal-bootstrap.stage0-posix.hex0-seed
- minimal-bootstrap.stage0-posix.hex2
- minimal-bootstrap.stage0-posix.kaem-minimal
- minimal-bootstrap.stage0-posix.kaem-unwrapped
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M0
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-0
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-0-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-0-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-0-footer_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-1-footer_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-1_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M1-macro-1_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M2-0-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M2-0-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M2-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M2-0_c
- minimal-bootstrap.stage0-posix.mescc-tools-boot.M2-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.blood-elf-0-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.blood-elf-0-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.blood-elf-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.blood-elf-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.catm
- minimal-bootstrap.stage0-posix.mescc-tools-boot.cc_arch
- minimal-bootstrap.stage0-posix.mescc-tools-boot.cc_arch-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.cc_arch-1_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2-0
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2-1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-0-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-0-footer_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-0_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-0_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-2-footer_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-2_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.hex2_linker-2_hex2
- minimal-bootstrap.stage0-posix.mescc-tools-boot.kaem-footer_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.kaem_M1
- minimal-bootstrap.stage0-posix.mescc-tools-boot.kaem_hex2
- minimal-bootstrap.stage0-posix.src
- minimal-bootstrap.test
- minimal-bootstrap.tinycc-mes.compiler
- minimal-bootstrap.tinycc-mes.libs
- minimal-bootstrap.tinycc-mes.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.prev.libs
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.prev.prev.compiler
- minimal-bootstrap.tinycc-mes.prev.prev.prev.prev.prev.prev.prev.libs
- minimal-bootstrap.tinycc-musl-intermediate.compiler
- minimal-bootstrap.tinycc-musl-intermediate.libs
- minimal-bootstrap.tinycc-musl.compiler
- minimal-bootstrap.tinycc-musl.libs
- minimal-bootstrap.xz
- minimal-bootstrap.zlib
