From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.15.8 -> 4.16.0
Date: Thu, 26 Feb 2026 20:09:24 +0000
Message-ID: <493100.c3968946295@nixpkgs.nixlore.dev>
In-Reply-To: <493100@nixpkgs.nixlore.dev>
References: <493100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493100#issuecomment-3968946295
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

  :x: 60 packages failed to build:

- acl2
- angr-management
- angr-management.dist
- exo
- exo.dist
- glasgow
- glasgow.dist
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
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- simbaplusplus

  :white_check_mark: 114 packages built:

- alive2
- boogie
- circt
- circt.dev
- circt.lib
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- dafny
- ghidra-extensions.kaiju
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

acl2
<pre>Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-user-defs.cert on 26-Feb-2026 19:19:36.952
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-user-defs.cert (6.334s) at 26-Feb-2026 19:19:43.292
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-lemmas.cert on 26-Feb-2026 19:19:43.329
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/doppelgangers.cert (136.645s) at 26-Feb-2026 19:20:25.279
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-apply.cert on 26-Feb-2026 19:20:25.303
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/defattach-demo.cert on 26-Feb-2026 19:20:25.303
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/defattach-demo.cert (2.860s) at 26-Feb-2026 19:20:28.166
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-apply.cert (7.369s) at 26-Feb-2026 19:20:32.686
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-user-defs.cert on 26-Feb-2026 19:20:32.710
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-user-defs.cert (5.074s) at 26-Feb-2026 19:20:37.788
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-lemmas.cert on 26-Feb-2026 19:20:37.814
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/evaluation-lemmas.cert (137.169s) at 26-Feb-2026 19:22:00.504
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/all-warrants-valid.cert on 26-Feb-2026 19:22:00.528
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model/ex2/all-warrants-valid.cert (1.920s) at 26-Feb-2026 19:22:02.451
make[1]: Leaving directory &#x27;/nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model&#x27;
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/evaluation-lemmas.cert (170.820s) at 26-Feb-2026 19:23:28.638
Making /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/all-warrants-valid.cert on 26-Feb-2026 19:23:28.661
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2/ex2/all-warrants-valid.cert (1.900s) at 26-Feb-2026 19:23:30.565
make[1]: Leaving directory &#x27;/nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/projects/apply-model-2&#x27;
Built /nix/store/hv0wlc99kqrpydyl15jnvqk1s38mam7a-acl2-8.6/share/acl2/books/system/fmt-support.cert (729.738s) at 26-Feb-2026 19:24:43.982</pre>

haskellPackages.copilot-language_4_6_1
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.b30ywYOb4Q/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.b30ywYOb4Q/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/9chcnk78v0bcrdl1ic5nsn5d1mramsij-copilot-language-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gp04zx8vw2qlwg4c9li9cpkqm59q0fwj-copilot-language-4.6.1-doc/share/doc/copilot-language-4.6.1 --with-gcc=gcc --package-db=/build/tmp.b30ywYOb4Q/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-language-4.6.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-interpreter &gt;=4.6.1 &amp;&amp; &lt;4.7,
    copilot-theorem &gt;=4.6.1 &amp;&amp; &lt;4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.copilot-libraries_4_6_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.kgYfZOiFSd/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.kgYfZOiFSd/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/ax4nh9wjhr6hgp3y96pzdwbyf6az1jiv-copilot-libraries-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/n72y1qfjnzy2f4l28xw4bjl96kv5pa6h-copilot-libraries-4.6.1-doc/share/doc/copilot-libraries-4.6.1 --with-gcc=gcc --package-db=/build/tmp.kgYfZOiFSd/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-libraries-4.6.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-language &gt;=4.6.1 &amp;&amp; &lt;4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.copilot-sbv
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.a5GxxBg7ux/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.a5GxxBg7ux/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/iri0wj923948v9xibic6zdwfb7ggs4cb-copilot-sbv-2.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/isn4161xj351i8x550js8q6iwc2p6ww1-copilot-sbv-2.2.1-doc/share/doc/copilot-sbv-2.2.1 --with-gcc=gcc --package-db=/build/tmp.a5GxxBg7ux/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-sbv-2.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core ==2.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.copilot_4_6_1
<pre>[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.7SHdKM1dyh/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/4sin1827q8igcvls8zj2xiw1rjs4rvc6-copilot-4.6.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/akyfi8k55dhy6jw2q7flf8r7nzk6z2jg-copilot-4.6.1-doc/share/doc/copilot-4.6.1 --with-gcc=gcc --package-db=/build/tmp.7SHdKM1dyh/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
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
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.grisette-monad-coroutine
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.RXw6XZMAgp/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.RXw6XZMAgp/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/x7s63m9v3bzj47zsid045jfcpp1slnm6-grisette-monad-coroutine-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/7fl6xypxa115z68nl2xq7qrbhn76ayds-grisette-monad-coroutine-0.2.0.0-doc/share/doc/grisette-monad-coroutine-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.RXw6XZMAgp/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring grisette-monad-coroutine-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.2 &amp;&amp; &lt;2.15, grisette &gt;=0.4.0 &amp;&amp; &lt;0.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.liquid-fixpoint_0_9_6_3_5
<pre>    Disabled because it needs MultilineStrings (ghc &gt;= 9.12.1): OK
  interpret
    computes a fixpoint:                                        OK (2.45s)
      +++ OK, passed 2000 tests; 242 discarded.
  undoANFSimplifyingWith id id
    id on empty env:                                            OK
    id when env contains no lq_anf$* bindings:                  OK (0.04s)
      +++ OK, passed 500 tests; 49 discarded.
    zero anf vars left afterwards, starting with:
      no anf vars:                                              OK (0.03s)
        +++ OK, passed 500 tests; 16 discarded.
      single-level anf vars:                                    OK (0.04s)
        +++ OK, passed 500 tests; 14 discarded.
      chained anf vars:                                         OK (0.05s)
        +++ OK, passed 500 tests; 15 discarded.

All 69 tests passed (2.65s)
Test suite tasty: PASS
Test suite logged to: dist/test/liquid-fixpoint-0.9.6.3.5-tasty.log
1 of 2 test suites (1 of 2 test cases) passed.</pre>

haskellPackages.liquidhaskell-boot_0_9_12_2_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.o0RnOropJn/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.o0RnOropJn/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/09yd0j75y2wy7h1047aayhnpgdlvqg4h-liquidhaskell-boot-0.9.12.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/3b39kmwgjv0p2r9d0bb8krizwl8b0p7d-liquidhaskell-boot-0.9.12.2.1-doc/share/doc/liquidhaskell-boot-0.9.12.2.1 --with-gcc=gcc --package-db=/build/tmp.o0RnOropJn/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/xva1k28a3vq0lkzf9f6q43krfq1lnmgr-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-boot-0.9.12.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.12 &amp;&amp; &lt;9.13, liquid-fixpoint ==0.9.6.3.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.liquidhaskell_0_9_12_2_1
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.2ZEOzuxRRD/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.2ZEOzuxRRD/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/56dp15bbk6rqlincw07jr17jcjf0a6mm-liquidhaskell-0.9.12.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/qmxkqz1q17pi6zkfqf8ihyidndlq409v-liquidhaskell-0.9.12.2.1-doc/share/doc/liquidhaskell-0.9.12.2.1 --with-gcc=gcc --package-db=/build/tmp.2ZEOzuxRRD/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib --extra-include-dirs=/nix/store/4s5gz6d7mhi1x9396c4dhkvz40mc6nh1-z3-4.16.0-dev/include --extra-lib-dirs=/nix/store/4s5gz6d7mhi1x9396c4dhkvz40mc6nh1-z3-4.16.0-dev/lib --extra-lib-dirs=/nix/store/c651f2bjjbaxr5hf0db6lag5z1yj8yx7-z3-4.16.0-lib/lib --extra-lib-dirs=/nix/store/xva1k28a3vq0lkzf9f6q43krfq1lnmgr-ghc-9.10.3/lib
Using Parsec parser
Configuring liquidhaskell-0.9.12.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    liquidhaskell-boot ==0.9.12.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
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
setupCompileFlags: -package-db=/build/tmp.mkXiPApDpa/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.mkXiPApDpa/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/1dbdw1cbmrhvcmd3xps2rdciqbcxi1wk-sbv-program-1.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/sqjv4xpyxc9wkwjjsbg6injyyzpinybw-sbv-program-1.1.0.0-doc/share/doc/sbv-program-1.1.0.0 --with-gcc=gcc --package-db=/build/tmp.mkXiPApDpa/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring sbv-program-1.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    bifunctors &gt;=5.5.13 &amp;&amp; &lt;5.6,
    containers &gt;=0.6.5 &amp;&amp; &lt;0.7,
    sbv &gt;=9.0 &amp;&amp; &lt;9.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.sbvPlugin
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Fix6enGJAp/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Fix6enGJAp/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/a4kmhcgmjrvprxhlgp0jfkp49dvk3lln-sbvPlugin-9.14.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/rc2ppvmg6k1fjb3yarbqpjycvdhxk2aj-sbvPlugin-9.14.1-doc/share/doc/sbvPlugin-9.14.1 --with-gcc=gcc --package-db=/build/tmp.Fix6enGJAp/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/xva1k28a3vq0lkzf9f6q43krfq1lnmgr-ghc-9.10.3/lib
Using Parsec parser
Configuring sbvPlugin-9.14.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.14.1, sbv &gt;=13.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.sbv_13_5
<pre>HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at ./Data/SBV/Control/Utils.hs:1945:71 in sbv-13.5-9ljKmeOGtNg2DI8Ki58F3Y:Data.SBV.Control.Utils

Test suite SBVConnections: FAIL
Test suite logged to: dist/test/sbv-13.5-SBVConnections.log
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
setupCompileFlags: -package-db=/build/tmp.2LDqTW4FZt/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.2LDqTW4FZt/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/7xfnbwng2bsr81pcs4jw1blc9ns777w7-scheduling-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kbpcwzx9shxh60hznzfg932r70p104pz-scheduling-0.1.0.0-doc/share/doc/scheduling-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.2LDqTW4FZt/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring scheduling-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    gogol ==0.5.0, gogol-sheets ==0.5.0, mtl ==2.2.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

haskellPackages.verifiable-expressions
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.lmKSOY3sEo/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.lmKSOY3sEo/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/lpmfkw1ibxdamqrkcd0p76wkn14x7382-verifiable-expressions-0.6.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/vgkkv3jhiaz3kvlz54vl8wx0dpdz21np-verifiable-expressions-0.6.3-doc/share/doc/verifiable-expressions-0.6.3 --with-gcc=gcc --package-db=/build/tmp.lmKSOY3sEo/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring verifiable-expressions-0.6.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers &gt;=0.5.7 &amp;&amp; &lt;0.7, sbv &gt;=10.0 &amp;&amp; &lt;11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.tinygrad
<pre>=============================== warnings summary ===============================
../../nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_func_only

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: 49 warnings
  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1428: PytestConfigWarning: Unknown config option: timeout_method

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_jit.py::TestJit::test_approx_jit_timeout - DeadlineExceeded(&#x27;Test took 42450.88ms, which exceeds the deadline of 20000.00ms. If you expect test cases to take this long, you can use @settings(deadline=...) to either set a higher deadline, or to disable it with deadline=None.&#x27;) [single exception in FlakyFailure]
= 1 failed, 2495 passed, 544 skipped, 45 xfailed, 147 warnings in 122.19s (0:02:02) =</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/iacqzjwjdd2rlfxc137fcmp1hf543s55-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/iacqzjwjdd2rlfxc137fcmp1hf543s55-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.deal-solver
<pre>tests/test_subcalls.py::test_call_another_kwarg_order
tests/test_unsupported.py::test_unsupported[min([1], **{})-dict unpacking is unsupported]
  /build/source/deal_solver/_eval_expr.py:345: DeprecationWarning: importing &#x27;Keyword&#x27; from &#x27;astroid&#x27; is deprecated and will be removed in v5, import it from &#x27;astroid.nodes&#x27; instead
    assert isinstance(keyword, astroid.Keyword)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_real-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 123-argument of type &#x27;int&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;int&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;int&#x27; is not a container or iterable&quot;
FAILED tests/test_type_errors.py::test_type_error__table[prefer_fp-13 in 1.3-argument of type &#x27;float&#x27; is not iterable] - AssertionError: Regex pattern did not match.
  Expected regex: &quot;argument\\ of\\ type\\ &#x27;float&#x27;\\ is\\ not\\ iterable&quot;
  Actual message: &quot;argument of type &#x27;float&#x27; is not a container or iterable&quot;
=============== 4 failed, 6586 passed, 19081 warnings in 33.66s ================</pre>

simbaplusplus
<pre>/build/source/LLVMParser.cpp:2324:21: warning: &#x27;void llvm::Instruction::insertBefore(llvm::Instruction*)&#x27; is deprecated: Use iterators as instruction positions [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2324 |   NewI-&gt;insertBefore(F-&gt;getEntryBlock().getTerminator());
      |   ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/g8r229mkcdkkgfg5h90dp51a9rakvhfg-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:217:37: note: declared here
  217 |                            &quot;&quot;) void insertBefore(Instruction *InsertPos);
      |                                     ^~~~~~~~~~~~
/build/source/LLVMParser.cpp:2331:72: warning: &#x27;llvm::InsertPosition::InsertPosition(llvm::Instruction*)&#x27; is deprecated: Use BasicBlock::iterators for insertion instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 2331 |                                        F-&gt;getEntryBlock().getTerminator());
      |                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/nix/store/g8r229mkcdkkgfg5h90dp51a9rakvhfg-llvm-21.1.8-dev/include/llvm/IR/Instruction.h:58:7: note: declared here
   58 |       InsertPosition(Instruction *InsertBefore);
      |       ^~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/SiMBAPass.dir/build.make:121: CMakeFiles/SiMBAPass.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1246: CMakeFiles/SiMBAPass.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/SiMBA++.dir/build.make:93: CMakeFiles/SiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:286: CMakeFiles/SiMBA++.dir/all] Error 2
make[2]: *** [CMakeFiles/LSiMBA++.dir/build.make:93: CMakeFiles/LSiMBA++.dir/LLVMParser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:318: CMakeFiles/LSiMBA++.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
