From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Switch Cygwin over to GCC NG
Date: Fri, 21 Aug 2026 21:22:39 +0000
Message-ID: <552087.c5375557517@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087#issuecomment-5375557517
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552087`
Commit: `5acbc090bbdf262b0a0be6d580840483ade0705c`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 24 packages built:

- extra-container
- gccNGPackages.gcc (gccNGPackages_15.gcc)
- gccNGPackages.gcc-unwrapped (gccNGPackages_15.gcc-unwrapped)
- gccNGPackages.gccNoLibgcc (gccNGPackages_15.gccNoLibgcc)
- gccNGPackages.gccWithLibatomic (gccNGPackages_15.gccWithLibatomic)
- gccNGPackages.gccWithLibc (gccNGPackages_15.gccWithLibc)
- gccNGPackages.gccWithLibcAndBasicLibgcc (gccNGPackages_15.gccWithLibcAndBasicLibgcc)
- gccNGPackages.gccWithLibgcc (gccNGPackages.gccWithLibgccNoCxx, gccNGPackages_15.gccWithLibgcc, gccNGPackages_15.gccWithLibgccNoCxx)
- gccNGPackages.gccWithLibssp (gccNGPackages_15.gccWithLibssp)
- gccNGPackages.gfortran (gccNGPackages_15.gfortran)
- gccNGPackages.gfortran-unwrapped (gccNGPackages_15.gfortran-unwrapped)
- gccNGPackages.gfortranNoLibgfortran (gccNGPackages_15.gfortranNoLibgfortran)
- gccNGPackages.libatomic (gccNGPackages_15.libatomic)
- gccNGPackages.libgcc (gccNGPackages.libgcc-libc, gccNGPackages_15.libgcc, gccNGPackages_15.libgcc-libc)
- gccNGPackages.libgcc-no-libc (gccNGPackages_15.libgcc-no-libc)
- gccNGPackages.libgfortran (gccNGPackages_15.libgfortran)
- gccNGPackages.libgomp (gccNGPackages_15.libgomp)
- gccNGPackages.libsanitizer (gccNGPackages_15.libsanitizer)
- gccNGPackages.libssp (gccNGPackages_15.libssp)
- gccNGPackages.libstdcxx (gccNGPackages_15.libstdcxx)
- gccNGPackages.stdenv (gccNGPackages_15.stdenv)
- nixos-container
- nixpkgs-manual
- tests.lib-tests
