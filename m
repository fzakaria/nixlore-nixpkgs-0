From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: 2.6.5 -> 2.7.0
Date: Mon, 25 Aug 2025 01:56:01 +0000
Message-ID: <436408.c3218589276@nixpkgs.nixlore.dev>
In-Reply-To: <436408@nixpkgs.nixlore.dev>
References: <436408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436408#issuecomment-3218589276
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436408`
Commit: `c7d86c85a720410fd98741b612051c52ceace136`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- glasgow
- glasgow.dist
- maude
- tamarin-prover

  :white_check_mark: 33 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crucible-symio
- haskellPackages.crucible-symio.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sby
- yices

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- glasgow
- glasgow.dist
- maude
- tamarin-prover

  :white_check_mark: 33 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crucible-symio
- haskellPackages.crucible-symio.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sby
- yices

---
### `x86_64-darwin`

  :x: 36 packages failed to build:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crucible-symio
- haskellPackages.crucible-symio.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- maude
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sby
- yices

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- glasgow
- glasgow.dist
- maude

  :white_check_mark: 33 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crucible-symio
- haskellPackages.crucible-symio.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sby
- yices

---

Error logs: `x86_64-linux`

maude
<pre>      |                 YICES_STATUS_UNSAT
../../../src/Mixfix/yices2_Bindings.cc: In member function 'virtual SMT_EngineWrapper::Result VariableGenerator::checkDag(DagNode*)':
../../../src/Mixfix/yices2_Bindings.cc:126:17: error: 'STATUS_SAT' was not declared in this scope; did you mean 'YICES_STATUS_SAT'?
  126 |   if (result == STATUS_SAT)
      |                 ^~~~~~~~~~
      |                 YICES_STATUS_SAT
../../../src/Mixfix/yices2_Bindings.cc:128:17: error: 'STATUS_UNSAT' was not declared in this scope; did you mean 'YICES_STATUS_UNSAT'?
  128 |   if (result == STATUS_UNSAT)
      |                 ^~~~~~~~~~~~
      |                 YICES_STATUS_UNSAT
make[4]: *** [Makefile:1365: libmixfix_a-variableGenerator.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory '/build/Maude-Maude3.4/Opt/src/Mixfix'
make[3]: *** [Makefile:612: all] Error 2
make[3]: Leaving directory '/build/Maude-Maude3.4/Opt/src/Mixfix'
make[2]: *** [Makefile:359: all-recursive] Error 1
make[2]: Leaving directory '/build/Maude-Maude3.4/Opt/src'
make[1]: *** [Makefile:377: all-recursive] Error 1
make[1]: Leaving directory '/build/Maude-Maude3.4/Opt'
make: *** [Makefile:318: all] Error 2</pre>

---

Error logs: `aarch64-linux`

maude
<pre>      |                 YICES_STATUS_UNSAT
../../../src/Mixfix/yices2_Bindings.cc: In member function 'virtual SMT_EngineWrapper::Result VariableGenerator::checkDag(DagNode*)':
../../../src/Mixfix/yices2_Bindings.cc:126:17: error: 'STATUS_SAT' was not declared in this scope; did you mean 'YICES_STATUS_SAT'?
  126 |   if (result == STATUS_SAT)
      |                 ^~~~~~~~~~
      |                 YICES_STATUS_SAT
../../../src/Mixfix/yices2_Bindings.cc:128:17: error: 'STATUS_UNSAT' was not declared in this scope; did you mean 'YICES_STATUS_UNSAT'?
  128 |   if (result == STATUS_UNSAT)
      |                 ^~~~~~~~~~~~
      |                 YICES_STATUS_UNSAT
make[4]: *** [Makefile:1365: libmixfix_a-variableGenerator.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory '/build/Maude-Maude3.4/Opt/src/Mixfix'
make[3]: *** [Makefile:612: all] Error 2
make[3]: Leaving directory '/build/Maude-Maude3.4/Opt/src/Mixfix'
make[2]: *** [Makefile:359: all-recursive] Error 1
make[2]: Leaving directory '/build/Maude-Maude3.4/Opt/src'
make[1]: *** [Makefile:377: all-recursive] Error 1
make[1]: Leaving directory '/build/Maude-Maude3.4/Opt'
make: *** [Makefile:318: all] Error 2</pre>

---

Error logs: `x86_64-darwin`

yices
<pre>copying path '/nix/store/q1b0vnd0p3158n1a44vk7xv5s7v22vv2-cudd-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v9lzk0a7fm6jw9zvkvq8qr3yvljzg7ax-ncurses-abi5-compat-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/6z1l0d87icz0mlh6d4g9q1pwiykgb70m-ncurses-abi5-compat-6.5-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qmbwp2rlacfpxg8lv9y484q9323q8f48-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/36k3qj0pryyci06x6aylbcnbfxmg7nvf-gperf-3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/v4570kz09jbz3w5dmkgqsi4m9794lc4i-libpoly-0.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/anbpadlsipwm4spdsb265abx1jny55ix-gmp-with-cxx-6.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xy4dmjy8ny77kfaka014i7sr5iaiaizh-ncurses-abi5-compat-6.5-dev' from 'https://cache.nixos.org'...
Connection to darwin-build-box.nix-community.org closed by remote host.
client_loop: send disconnect: Broken pipe</pre>

---

Error logs: `aarch64-darwin`

maude
<pre>../../../src/Mixfix/yices2_Bindings.cc:99:17: error: use of undeclared identifier 'STATUS_UNSAT'
   99 |   if (result == STATUS_UNSAT)
      |                 ^
../../../src/Mixfix/yices2_Bindings.cc:126:17: error: use of undeclared identifier 'STATUS_SAT'
  126 |   if (result == STATUS_SAT)
      |                 ^
../../../src/Mixfix/yices2_Bindings.cc:128:17: error: use of undeclared identifier 'STATUS_UNSAT'
  128 |   if (result == STATUS_UNSAT)
      |                 ^
4 errors generated.
make[4]: *** [Makefile:1365: libmixfix_a-variableGenerator.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory '/nix/var/nix/builds/nix-build-maude-3.4.drv-0/b/Maude-Maude3.4/Opt/src/Mixfix'
make[3]: *** [Makefile:612: all] Error 2
make[3]: Leaving directory '/nix/var/nix/builds/nix-build-maude-3.4.drv-0/b/Maude-Maude3.4/Opt/src/Mixfix'
make[2]: *** [Makefile:359: all-recursive] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-build-maude-3.4.drv-0/b/Maude-Maude3.4/Opt/src'
make[1]: *** [Makefile:377: all-recursive] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-build-maude-3.4.drv-0/b/Maude-Maude3.4/Opt'
make: *** [Makefile:318: all] Error 2</pre>
