From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.8 -> 4.16.0
Date: Thu, 09 Apr 2026 04:16:23 +0000
Message-ID: <493100.c4211413671@nixpkgs.nixlore.dev>
In-Reply-To: <493100@nixpkgs.nixlore.dev>
References: <493100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493100#issuecomment-4211413671
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493100`
Commit: `2930054a0da19f4c3a8303172c2e58a8e1624a7b`

---
### `x86_64-linux`

  :fast_forward: 71 packages marked as broken and skipped:

- haskellPackages.Quelea
- haskellPackages.Quelea.doc
- haskellPackages.arduino-copilot
- haskellPackages.arduino-copilot.doc
- haskellPackages.camfort
- haskellPackages.camfort.doc
- haskellPackages.copilot-frp-sketch
- haskellPackages.copilot-frp-sketch.doc
- haskellPackages.copilot-verifier
- haskellPackages.copilot-visualizer
- haskellPackages.copilot-visualizer.data
- haskellPackages.copilot-visualizer.doc
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- haskellPackages.cryptol
- haskellPackages.cryptol.data
- haskellPackages.expressions-z3
- haskellPackages.expressions-z3.doc
- haskellPackages.ez3
- haskellPackages.ez3.doc
- haskellPackages.hedgehog-gen-json
- haskellPackages.hedgehog-gen-json.doc
- haskellPackages.liquid-base
- haskellPackages.liquid-base.data
- haskellPackages.liquid-base.doc
- haskellPackages.liquid-bytestring
- haskellPackages.liquid-bytestring.data
- haskellPackages.liquid-bytestring.doc
- haskellPackages.liquid-containers
- haskellPackages.liquid-containers.data
- haskellPackages.liquid-containers.doc
- haskellPackages.liquid-finfield
- haskellPackages.liquid-finfield.doc
- haskellPackages.liquid-ghc-prim
- haskellPackages.liquid-ghc-prim.data
- haskellPackages.liquid-ghc-prim.doc
- haskellPackages.liquid-parallel
- haskellPackages.liquid-parallel.doc
- haskellPackages.liquid-platform
- haskellPackages.liquid-platform.doc
- haskellPackages.liquid-prelude
- haskellPackages.liquid-prelude.doc
- haskellPackages.liquid-vector
- haskellPackages.liquid-vector.doc
- haskellPackages.locked-poll
- haskellPackages.locked-poll.doc
- haskellPackages.ntha
- haskellPackages.ntha.data
- haskellPackages.ntha.doc
- haskellPackages.quickcheck-regex
- haskellPackages.quickcheck-regex.doc
- haskellPackages.quickcheck-relaxng
- haskellPackages.quickcheck-relaxng.doc
- haskellPackages.regex-genex
- haskellPackages.regex-genex.doc
- haskellPackages.safe-coupling
- haskellPackages.safe-coupling.doc
- haskellPackages.sketch-frp-copilot
- haskellPackages.sketch-frp-copilot.doc
- haskellPackages.target
- haskellPackages.target.doc
- haskellPackages.z3-encoding
- haskellPackages.z3-encoding.doc
- haskellPackages.zephyr-copilot
- haskellPackages.zephyr-copilot.doc
- klee
- libbap
- ocamlPackages.bap

  :x: 63 packages failed to build:

- angr-management
- angr-management.dist
- exo
- exo.dist
- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-language_4_6_1
- haskellPackages.copilot-language_4_6_1.doc
- haskellPackages.copilot-libraries_4_6_1
- haskellPackages.copilot-libraries_4_6_1.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.copilot_4_6_1
- haskellPackages.copilot_4_6_1.doc
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.liquid-fixpoint_0_9_6_3_5
- haskellPackages.liquid-fixpoint_0_9_6_3_5.doc
- haskellPackages.liquidhaskell-boot_0_9_12_2_1
- haskellPackages.liquidhaskell-boot_0_9_12_2_1.doc
- haskellPackages.liquidhaskell_0_9_12_2_1
- haskellPackages.liquidhaskell_0_9_12_2_1.doc
- haskellPackages.quick-process
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.sbv_13_5
- haskellPackages.sbv_13_5.data
- haskellPackages.sbv_13_5.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.verifiable-expressions
- haskellPackages.verifiable-expressions.doc
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.deal
- python314Packages.deal-solver
- python314Packages.deal-solver.dist
- python314Packages.deal.dist
- python314Packages.icontract
- python314Packages.icontract.dist
- python314Packages.pylddwrap
- python314Packages.pylddwrap.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- simbaplusplus

  :white_check_mark: 117 packages built:

- acl2
- alive2
- boogie
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.copilot.doc
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.grisette
- haskellPackages.grisette.doc
- haskellPackages.hasmtlib
- haskellPackages.hasmtlib.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc
- haskellPackages.liquid-fixpoint
- haskellPackages.liquid-fixpoint.doc
- haskellPackages.liquidhaskell
- haskellPackages.liquidhaskell-boot
- haskellPackages.liquidhaskell-boot.doc
- haskellPackages.rest-rewrite
- haskellPackages.sbv
- haskellPackages.sbv.data
- haskellPackages.sbv.doc
- haskellPackages.smtlib-backends-process
- haskellPackages.smtlib-backends-process.doc
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- key
- nixpkgs-manual
- ocamlPackages.opam-client
- ocamlPackages.opam-solver
- ocamlPackages.oui
- ocamlPackages.smtml
- ocamlPackages.symex
- ocamlPackages.z3
- owi
- pony-corral
- ponyc
- prusa-slicer
- prusa-slicer.debug
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- z3.python (python313Packages.z3-solver)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.bap
- python314Packages.bap.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.model-checker
- python314Packages.model-checker.dist
- python314Packages.z3-solver (python314Packages.z3-solver.dev, python314Packages.z3-solver.lib, python314Packages.z3-solver.python)
- sail-riscv
- sby
- solc
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- symcc
- ugarit
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `x86_64-linux`

haskellPackages.copilot-language_4_6_1
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.7eDjz2lUGy/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.7eDjz2lUGy/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/j74pjx9k0i77qvfy0n97zln60fy47zvc-copilot-language-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gcrk9019ms94grhbzi279rah26p6k24f-copilot-language-4.6.1-doc/share/doc/copilot-language-4.6.1 --with-gcc=gcc --package-db=/build/tmp.7eDjz2lUGy/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-language-4.6.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-interpreter &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-theorem &gt;=4.6.1 &amp;&amp; &lt;4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.copilot-libraries_4_6_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Jzn7HKfbYP/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Jzn7HKfbYP/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/h14vzb67fi00af7ab2iz9l66ssmapsmd-copilot-libraries-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/8s1hfnljsr6s8j3l725zhp187mx38bq3-copilot-libraries-4.6.1-doc/share/doc/copilot-libraries-4.6.1 --with-gcc=gcc --package-db=/build/tmp.Jzn7HKfbYP/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-libraries-4.6.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-language &gt;=4.6.1 &amp;&amp; &lt;4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.copilot-sbv
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.h5GVz2ve8a/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.h5GVz2ve8a/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/i62lc1rdyrn38c3w08gkmxman4lkjsyd-copilot-sbv-2.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kkrhakch6f86jy34d11b8y6xx4q8x1hp-copilot-sbv-2.2.1-doc/share/doc/copilot-sbv-2.2.1 --with-gcc=gcc --package-db=/build/tmp.h5GVz2ve8a/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-sbv-2.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core ==2.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.copilot_4_6_1
<pre>[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.DqeZEtLCQC/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/17icf0wlnjq11606fjp0p6bal3jjakqx-copilot-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/ck42h8dp55g82ydnkqh25248i3027cka-copilot-4.6.1-doc/share/doc/copilot-4.6.1 --with-gcc=gcc --package-db=/build/tmp.DqeZEtLCQC/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-4.6.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-c99 &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-core &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-language &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-libraries &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-prettyprinter &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-theorem &gt;=4.6.1 &amp;&amp; &lt;4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.grisette-monad-coroutine
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.QUKYcS2hJx/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.QUKYcS2hJx/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/nigpiw9k4ibz8wggxgi2rwzp53wsy1jb-grisette-monad-coroutine-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/iai13cjx0ismr8v86i74i0jkv6g7rxar-grisette-monad-coroutine-0.2.0.0-doc/share/doc/grisette-monad-coroutine-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.QUKYcS2hJx/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring grisette-monad-coroutine-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.2 &amp;&amp; &lt;2.15, grisette &gt;=0.4.0 &amp;&amp; &lt;0.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.liquid-fixpoint_0_9_6_3_5
<pre>        Use -p &#x27;/cvc5-pos.T753A.fq/&#x27; to rerun this test only.
      literals05.fq:          /bin/sh: fixpoint: not found

/bin/sh: fixpoint: not found

FAIL
        tests/test.hs:171:
        Wrong exit code
        expected: ExitSuccess
         but got: ExitFailure 127
        Use -p &#x27;/cvc5-pos.literals05.fq/&#x27; to rerun this test only.
      poly0.fq:               FAIL
        tests/test.hs:171:
        Wrong exit code
        expected: ExitSuccess
         but got: ExitFailure 127
        Use -p &#x27;/cvc5-pos.poly0.fq/&#x27; to rerun this test only.
Test suite test: FAIL
Test suite logged to: dist/test/liquid-fixpoint-0.9.6.3.5-test.log
1 of 2 test suites (1 of 2 test cases) passed.</pre>

haskellPackages.liquidhaskell-boot_0_9_12_2_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.9hh2MOQ2Pn/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.9hh2MOQ2Pn/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/d9nnrx9vpfqc926i0ni3xn28r0apj4ny-liquidhaskell-boot-0.9.12.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/al6qhs69blqkqnpkm1w225krhzgrnb4m-liquidhaskell-boot-0.9.12.2.1-doc/share/doc/liquidhaskell-boot-0.9.12.2.1 --with-gcc=gcc --package-db=/build/tmp.9hh2MOQ2Pn/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-boot-0.9.12.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.12 &amp;&amp; &lt;9.13, liquid-fixpoint ==0.9.6.3.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.liquidhaskell_0_9_12_2_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.qATxtPZNTF/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.qATxtPZNTF/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/y0rwbmk455isyw7q347542nsbqnd2dcc-liquidhaskell-0.9.12.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/f63hz113cjxmjfiwvrgibrs95lkc2fhx-liquidhaskell-0.9.12.2.1-doc/share/doc/liquidhaskell-0.9.12.2.1 --with-gcc=gcc --package-db=/build/tmp.qATxtPZNTF/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib --extra-include-dirs=/nix/store/zjfr1cmf05rnnyz68p616ya5fmcam254-z3-4.16.0-dev/include --extra-lib-dirs=/nix/store/zjfr1cmf05rnnyz68p616ya5fmcam254-z3-4.16.0-dev/lib --extra-lib-dirs=/nix/store/7f33g4axjx25wg8hai4qj5hzajpcnp18-z3-4.16.0-lib/lib --extra-lib-dirs=/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-0.9.12.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    liquidhaskell-boot ==0.9.12.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.quick-process
<pre>  |
1 | -- {-# OPTIONS_GHC -ddump-splices #-}
  | ^

[6 of 9] Compiling CallSpecs.GitInitExit1 ( sandbox-effect/CallSpecs/GitInitExit1.hs, dist/build/sandbox-effect/sandbox-effect-tmp/CallSpecs/GitInitExit1.o, dist/build/sandbox-effect/sandbox-effect-tmp/CallSpecs/GitInitExit1.dyn_o )
sandbox-effect/CallSpecs/GitInitExit1.hs:1:1: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    Exception when trying to run compile-time code:
      user error (Program &quot;git&quot; is not found)
    Code: (genCallSpec
             [TrailingHelpValidate, SandboxValidate] &quot;git&quot;
             (ConstArg &quot;initt&quot;
                .*.
                  ExitCodeEqualTo (ExitFailure 1)
                    .*.
                      StdErrMatches &quot;is not a git command&quot;
                        .*. StdOutMatches &quot;^$&quot; .*. HNil))
  |
1 | -- {-# OPTIONS_GHC -ddump-splices #-}
  | ^
</pre>

haskellPackages.sbv-program
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.eXjMBHwt6u/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.eXjMBHwt6u/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/c8h0ahd92b1xf172fs9prbhy6rgr5hg8-sbv-program-1.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/b43ahw8ixs18b2ki795jhjgz3cyqq6d7-sbv-program-1.1.0.0-doc/share/doc/sbv-program-1.1.0.0 --with-gcc=gcc --package-db=/build/tmp.eXjMBHwt6u/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring sbv-program-1.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    bifunctors &gt;=5.5.13 &amp;&amp; &lt;5.6,
    containers &gt;=0.6.5 &amp;&amp; &lt;0.7,
    sbv &gt;=9.0 &amp;&amp; &lt;9.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.sbvPlugin
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.BMPGKToBIw/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.BMPGKToBIw/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/400ix37hxz2sslircpb8pdjrb3n2sh5f-sbvPlugin-9.14.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/yhpcwiwlgvkbnxcxvnh4216mgdhmfl4w-sbvPlugin-9.14.1-doc/share/doc/sbvPlugin-9.14.1 --with-gcc=gcc --package-db=/build/tmp.BMPGKToBIw/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/lib
Using Parsec parser
Configuring sbvPlugin-9.14.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.14.1, sbv &gt;=13.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.sbv_13_5
<pre>  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:315:19 in ghc-internal:GHC.Internal.IO.Exception
  ioException, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:319:20 in ghc-internal:GHC.Internal.IO.Exception

Test suite SBVDocTest: FAIL
Test suite logged to: dist/test/sbv-13.5-SBVDocTest.log
Test suite SBVHLint: RUNNING...
SBVHLint: hlint: rawSystem: posix_spawnp: does not exist (No such file or directory)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:315:19 in ghc-internal:GHC.Internal.IO.Exception
  ioException, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:319:20 in ghc-internal:GHC.Internal.IO.Exception

Test suite SBVHLint: FAIL
Test suite logged to: dist/test/sbv-13.5-SBVHLint.log
0 of 4 test suites (0 of 4 test cases) passed.</pre>

haskellPackages.scheduling
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Uv5HqrmlcX/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Uv5HqrmlcX/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/0h3m1cigx7imwbrw23j1iivqhrr63vh4-scheduling-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/8jga8a76s8diwsk9rk208l5vz6q437v5-scheduling-0.1.0.0-doc/share/doc/scheduling-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.Uv5HqrmlcX/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring scheduling-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    gogol ==0.5.0, gogol-sheets ==0.5.0, mtl ==2.2.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.verifiable-expressions
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.sqZSoPTgkG/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.sqZSoPTgkG/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/q9r7zc0gmqmpj1pa9j8inidpa987nqqm-verifiable-expressions-0.6.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/r7yhqmf7nkayx55fav20gya69125zf91-verifiable-expressions-0.6.3-doc/share/doc/verifiable-expressions-0.6.3 --with-gcc=gcc --package-db=/build/tmp.sqZSoPTgkG/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring verifiable-expressions-0.6.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers &gt;=0.5.7 &amp;&amp; &lt;0.7, sbv &gt;=10.0 &amp;&amp; &lt;11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4h4cvrmjngv6qj597ng9i3x8nbkg56q7-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_fusion_op.py::TestFusionOp::test_recursive_add - AssertionError: 3.8090612632222474 not less than 2.0
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 147 warnings in 480.48s (0:08:00) =</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s15x6j9yz53r95g43zcf94bbs4694d5m-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/3zawkmdk3bs97lwkinfq5lsffikyh39d-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.deal-solver
<pre>tests/test_contracts/test_ensure.py::test_cannot_resolve
tests/test_contracts/test_ensure.py::test_cannot_resolve
  /build/source/deal_solver/_eval_contracts.py:86: DeprecationWarning: importing &#x27;Lambda&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    if not isinstance(contract, astroid.Lambda):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 19081 warnings in 16.35s ================</pre>

python314Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/jr72lvbd30knbc3y1c17pd1rnxpll5f9-python3.14-pytest-9.0.2/lib/python3.14/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 33431.44ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 147 warnings in 495.05s (0:08:15) =</pre>

simbaplusplus
<pre>/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/v4va7gllsi2rk5lashq0kjm3sj5vpifm-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/v4va7gllsi2rk5lashq0kjm3sj5vpifm-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/LSiMBA++.dir/build.make:93: CMakeFiles/LSiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/LSiMBA++.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/SiMBAPass.dir/build.make:121: CMakeFiles/SiMBAPass.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1246: CMakeFiles/SiMBAPass.dir/all] Error 2
make[2]: *** [CMakeFiles/SiMBA++.dir/build.make:93: CMakeFiles/SiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/SiMBA++.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
