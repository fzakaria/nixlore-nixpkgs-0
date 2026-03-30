From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quadprogpp: rename from QuadProgpp
Date: Mon, 30 Mar 2026 11:48:42 +0000
Message-ID: <489663.c4154432652@nixpkgs.nixlore.dev>
In-Reply-To: <489663@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663#issuecomment-4154432652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489663`
Commit: `ccf4c5a7c6be228fde6b06a54a0c58b617960799`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.quick-process
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.verifiable-expressions
- haskellPackages.verifiable-expressions.doc
- haskellPackages.xxhash-ffi
- haskellPackages.xxhash-ffi.doc

  :white_check_mark: 17 packages built:

- haskell.package-list
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.grisette
- haskellPackages.grisette.doc
- haskellPackages.hackage-db-unstable
- haskellPackages.hackage-db-unstable.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.quick-process
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.xxhash-ffi
- haskellPackages.xxhash-ffi.doc

  :white_check_mark: 15 packages built:

- haskell.package-list
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.grisette
- haskellPackages.grisette.doc
- haskellPackages.hackage-db-unstable
- haskellPackages.hackage-db-unstable.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc

---
### `x86_64-darwin`

  :x: 17 packages failed to build:

- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.quick-process
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.verifiable-expressions
- haskellPackages.verifiable-expressions.doc
- haskellPackages.xxhash-ffi
- haskellPackages.xxhash-ffi.doc

  :white_check_mark: 17 packages built:

- haskell.package-list
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.grisette
- haskellPackages.grisette.doc
- haskellPackages.hackage-db-unstable
- haskellPackages.hackage-db-unstable.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc

---
### `aarch64-darwin`

  :x: 19 packages failed to build:

- haskellPackages.copilot-cbmc
- haskellPackages.copilot-cbmc.doc
- haskellPackages.copilot-sbv
- haskellPackages.copilot-sbv.doc
- haskellPackages.grisette
- haskellPackages.grisette-monad-coroutine
- haskellPackages.grisette-monad-coroutine.doc
- haskellPackages.grisette.doc
- haskellPackages.quick-process
- haskellPackages.sbv-program
- haskellPackages.sbv-program.doc
- haskellPackages.sbvPlugin
- haskellPackages.sbvPlugin.doc
- haskellPackages.scheduling
- haskellPackages.scheduling.doc
- haskellPackages.verifiable-expressions
- haskellPackages.verifiable-expressions.doc
- haskellPackages.xxhash-ffi
- haskellPackages.xxhash-ffi.doc

  :white_check_mark: 15 packages built:

- haskell.package-list
- haskellPackages.cabal2nix-unstable
- haskellPackages.cabal2nix-unstable.bin
- haskellPackages.cabal2nix-unstable.doc
- haskellPackages.crackNum
- haskellPackages.crackNum.doc
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.distribution-nixpkgs-unstable.data
- haskellPackages.distribution-nixpkgs-unstable.doc
- haskellPackages.hackage-db-unstable
- haskellPackages.hackage-db-unstable.doc
- haskellPackages.language-nix-unstable
- haskellPackages.language-nix-unstable.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc

---

Error logs: `x86_64-linux`

haskellPackages.copilot-sbv
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Q6Lm5gY2C2/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Q6Lm5gY2C2/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/k1v0vxq0pb8lqr9imx11np25idllq16q-copilot-sbv-2.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/977kch4k8lb6jmw6z580jm9yp2fxwk3z-copilot-sbv-2.2.1-doc/share/doc/copilot-sbv-2.2.1 --with-gcc=gcc --package-db=/build/tmp.Q6Lm5gY2C2/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-sbv-2.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core ==2.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.grisette-monad-coroutine
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.TxmeqtD1q6/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.TxmeqtD1q6/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/gqnlhyid6kfakmhg34697rwbsiizigkh-grisette-monad-coroutine-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/fgrb7krsdli6pi6vkzw3llz8xlw2gziq-grisette-monad-coroutine-0.2.0.0-doc/share/doc/grisette-monad-coroutine-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.TxmeqtD1q6/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring grisette-monad-coroutine-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.2 &amp;&amp; &lt;2.15, grisette &gt;=0.4.0 &amp;&amp; &lt;0.5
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
setupCompileFlags: -package-db=/build/tmp.HqoC3POnd1/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.HqoC3POnd1/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/244h3vqighgw5a536f825n5r6xdnbzpk-sbv-program-1.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/815vvaqbjkmsqc71193jkh0ba1r2fsgl-sbv-program-1.1.0.0-doc/share/doc/sbv-program-1.1.0.0 --with-gcc=gcc --package-db=/build/tmp.HqoC3POnd1/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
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
setupCompileFlags: -package-db=/build/tmp.niWj4GE53V/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.niWj4GE53V/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/xk4mm123mqn9342giyvgc5ga0lq0k6fl-sbvPlugin-9.14.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/54w9l3k5xqdqs2hd2fxgcysi5vs9aqj6-sbvPlugin-9.14.1-doc/share/doc/sbvPlugin-9.14.1 --with-gcc=gcc --package-db=/build/tmp.niWj4GE53V/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/lib
Using Parsec parser
Configuring sbvPlugin-9.14.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.14.1, sbv &gt;=13.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.scheduling
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.q63YWvvC0J/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.q63YWvvC0J/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/mbsm0m19bx7g5gdasnd3wyycsl4w4sh4-scheduling-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/ir65iad2yxj72rdvkrb4l4kkikwdry2n-scheduling-0.1.0.0-doc/share/doc/scheduling-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.q63YWvvC0J/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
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
setupCompileFlags: -package-db=/build/tmp.gwGTu4ylBG/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.gwGTu4ylBG/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/kydwjahmv3c51g9ppflb1w7sbv9sbwq9-verifiable-expressions-0.6.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gqfr1vzwcmv92abj70rxkymmjpq0zm6z-verifiable-expressions-0.6.3-doc/share/doc/verifiable-expressions-0.6.3 --with-gcc=gcc --package-db=/build/tmp.gwGTu4ylBG/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring verifiable-expressions-0.6.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers &gt;=0.5.7 &amp;&amp; &lt;0.7, sbv &gt;=10.0 &amp;&amp; &lt;11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.xxhash-ffi
<pre>source root is xxhash-ffi-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;xxhash-ffi-0.3.1/xxhash-ffi.cabal&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Ic9K7YLGLE/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.Ic9K7YLGLE/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/agh28qwlbcvf6jawzl3d7q01qvndd7di-xxhash-ffi-0.3.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/vmzc9wkjirsrgfw9ix908fnfwra1rk3q-xxhash-ffi-0.3.1-doc/share/doc/xxhash-ffi-0.3.1 --with-gcc=gcc --package-db=/build/tmp.Ic9K7YLGLE/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring xxhash-ffi-0.3.1...
Flags chosen: pkg-config=True
Error: [Cabal-7620]
The program &#x27;pkg-config&#x27; version &gt;=0.9.0 is required but it could not be found.
</pre>

---

Error logs: `aarch64-linux`

haskellPackages.copilot-sbv
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.SkGb8iWzp7/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.SkGb8iWzp7/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/gbzfcyndmkfggqkzdcsbyycvf5sgqj00-copilot-sbv-2.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gxs3ps4wrbqlcbnzi9698nv4wac0srfc-copilot-sbv-2.2.1-doc/share/doc/copilot-sbv-2.2.1 --with-gcc=gcc --package-db=/build/tmp.SkGb8iWzp7/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib
Using Parsec parser
Configuring copilot-sbv-2.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core ==2.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-38de:Distribution.Simple.Configure
</pre>

haskellPackages.grisette-monad-coroutine
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.XUewkNXxnh/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.XUewkNXxnh/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/bca1dwrjg5lb7injg5f687ljybp6rn2b-grisette-monad-coroutine-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/nsqnv0j6297glags41kcr7q1qjqa6rdk-grisette-monad-coroutine-0.2.0.0-doc/share/doc/grisette-monad-coroutine-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.XUewkNXxnh/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib
Using Parsec parser
Configuring grisette-monad-coroutine-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.2 &amp;&amp; &lt;2.15, grisette &gt;=0.4.0 &amp;&amp; &lt;0.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-38de:Distribution.Simple.Configure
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
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.8cl3KWulPb/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.8cl3KWulPb/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/yky7wmfcvawxd6d98siyyr23gcnk7akg-sbv-program-1.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/dysblfz8l89nm68s2ncqzv67ail5fz9z-sbv-program-1.1.0.0-doc/share/doc/sbv-program-1.1.0.0 --with-gcc=gcc --package-db=/build/tmp.8cl3KWulPb/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib
Using Parsec parser
Configuring sbv-program-1.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    bifunctors &gt;=5.5.13 &amp;&amp; &lt;5.6,
    containers &gt;=0.6.5 &amp;&amp; &lt;0.7,
    sbv &gt;=9.0 &amp;&amp; &lt;9.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-38de:Distribution.Simple.Configure
</pre>

haskellPackages.sbvPlugin
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.38LLoPXRR7/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.38LLoPXRR7/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/5dfa6h8yglpyj09zm1zfn16xz5r09qbw-sbvPlugin-9.14.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/nmk9ap84nxvcii7yw67fb2b7vy4lcidg-sbvPlugin-9.14.1-doc/share/doc/sbvPlugin-9.14.1 --with-gcc=gcc --package-db=/build/tmp.38LLoPXRR7/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/06zzxa20sgfhmay78wmpbpq6r35galpz-ghc-9.10.3/lib
Using Parsec parser
Configuring sbvPlugin-9.14.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.14.1, sbv &gt;=13.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-38de:Distribution.Simple.Configure
</pre>

haskellPackages.scheduling
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.nChVdwZ3L0/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.nChVdwZ3L0/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/v13kl9c5jaq8wfs7lxd9bzkb9fsay6ci-scheduling-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/ilmyznl474j59yz23jc103cwwwfnv79g-scheduling-0.1.0.0-doc/share/doc/scheduling-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.nChVdwZ3L0/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib
Using Parsec parser
Configuring scheduling-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    gogol ==0.5.0, gogol-sheets ==0.5.0, mtl ==2.2.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-38de:Distribution.Simple.Configure
</pre>

haskellPackages.xxhash-ffi
<pre>source root is xxhash-ffi-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;xxhash-ffi-0.3.1/xxhash-ffi.cabal&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.pKQGFdFJv7/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.pKQGFdFJv7/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/bijbvlswszsyygy7gb4iyrr8ch0ji8ai-xxhash-ffi-0.3.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/c9csid9agj40k2jx1j43g0jsjkx63mch-xxhash-ffi-0.3.1-doc/share/doc/xxhash-ffi-0.3.1 --with-gcc=gcc --package-db=/build/tmp.pKQGFdFJv7/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/vr8vwczn0mh3cylivrkawf9izl4znb41-ncurses-6.6/lib --extra-lib-dirs=/nix/store/92xdlb1wksbxrrby7naingaqamag50ip-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/cw6hdc2f0fpf8sscbxfz3d5x1yymys31-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/6jlvf7clxssbas581lgiykk0giwf4cmw-numactl-2.0.18/lib
Using Parsec parser
Configuring xxhash-ffi-0.3.1...
Flags chosen: pkg-config=True
Error: [Cabal-7620]
The program &#x27;pkg-config&#x27; version &gt;=0.9.0 is required but it could not be found.
</pre>

---

Error logs: `x86_64-darwin`

haskellPackages.copilot-sbv
<pre>source root is copilot-sbv-2.2.1
setting SOURCE_DATE_EPOCH to timestamp 1499858888 of file &quot;copilot-sbv-2.2.1/src/Copilot/Compile/SBV/Witness.hs&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-36382-737845771/tmp.1ObHmjwW6M/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-36382-737845771/tmp.1ObHmjwW6M/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/w424ldh8k3nl3nm5fy93kvahvjh01psp-copilot-sbv-2.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/y4r32ja9cyf499aj8b1ss72ngkpbv5f1-copilot-sbv-2.2.1-doc/share/doc/copilot-sbv-2.2.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-36382-737845771/tmp.1ObHmjwW6M/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring copilot-sbv-2.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    copilot-core ==2.2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
</pre>

haskellPackages.grisette-monad-coroutine
<pre>source root is grisette-monad-coroutine-0.2.0.0
setting SOURCE_DATE_EPOCH to timestamp 1704826669 of file &quot;grisette-monad-coroutine-0.2.0.0/grisette-monad-coroutine.cabal&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-89634-3531346437/tmp.t1AbfFBE0u/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-89634-3531346437/tmp.t1AbfFBE0u/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/9wrn6ng8hc4zlxx91bmz0jb38y3b5n4r-grisette-monad-coroutine-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/j28avdx96pyynvpl5gqvz2yyqs6n88lj-grisette-monad-coroutine-0.2.0.0-doc/share/doc/grisette-monad-coroutine-0.2.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-89634-3531346437/tmp.t1AbfFBE0u/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring grisette-monad-coroutine-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.2 &amp;&amp; &lt;2.15, grisette &gt;=0.4.0 &amp;&amp; &lt;0.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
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
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-28658-2589398656/tmp.urewMHFJXN/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-28658-2589398656/tmp.urewMHFJXN/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/mk4mhfygh0nf1krpj5cm1s8w9d0yxkny-sbv-program-1.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kf0azy814g3br8bq59j5gmqa1z3949c8-sbv-program-1.1.0.0-doc/share/doc/sbv-program-1.1.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-28658-2589398656/tmp.urewMHFJXN/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring sbv-program-1.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    bifunctors &gt;=5.5.13 &amp;&amp; &lt;5.6,
    containers &gt;=0.6.5 &amp;&amp; &lt;0.7,
    sbv &gt;=9.0 &amp;&amp; &lt;9.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
</pre>

haskellPackages.sbvPlugin
<pre>source root is sbvPlugin-9.14.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;sbvPlugin-9.14.1/tests/Run.hs&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-28690-2940231661/tmp.cDRKkzmIwu/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-28690-2940231661/tmp.cDRKkzmIwu/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/ys24m43ydlacysp6ddh6f5byh7pwhg3p-sbvPlugin-9.14.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/z5wb8wgq4hd1544s84x57g0794mdvd7i-sbvPlugin-9.14.1-doc/share/doc/sbvPlugin-9.14.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-28690-2940231661/tmp.cDRKkzmIwu/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-lib-dirs=/nix/store/xk40vpvzngscwc84kbckmyrr48iw1k9n-ghc-9.10.3/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring sbvPlugin-9.14.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc &gt;=9.14.1, sbv &gt;=13.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
</pre>

haskellPackages.scheduling
<pre>source root is scheduling-0.1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;scheduling-0.1.0.0/src/Control/Scheduling/TimeSpan.hs&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-41410-3761923454/tmp.ErnoQeKWR3/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-41410-3761923454/tmp.ErnoQeKWR3/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/i9krg1fk44iwrklkwskkl2ibgk86miyw-scheduling-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/88pmn76bj5jgqxry2i1iqg3gpl548srb-scheduling-0.1.0.0-doc/share/doc/scheduling-0.1.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-41410-3761923454/tmp.ErnoQeKWR3/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring scheduling-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    gogol ==0.5.0, gogol-sheets ==0.5.0, mtl ==2.2.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
</pre>

haskellPackages.verifiable-expressions
<pre>source root is verifiable-expressions-0.6.3
setting SOURCE_DATE_EPOCH to timestamp 1759140573 of file &quot;verifiable-expressions-0.6.3/verifiable-expressions.cabal&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-29464-340904000/tmp.FtgRafye18/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-29464-340904000/tmp.FtgRafye18/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/39630aalf81889kggkd582lqpqs6xf5y-verifiable-expressions-0.6.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/b72agpmz6dn7i8i963w2bbrlfymdxk6x-verifiable-expressions-0.6.3-doc/share/doc/verifiable-expressions-0.6.3 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-29464-340904000/tmp.FtgRafye18/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring verifiable-expressions-0.6.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers &gt;=0.5.7 &amp;&amp; &lt;0.7, sbv &gt;=10.0 &amp;&amp; &lt;11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-d77f:Distribution.Simple.Configure
</pre>

haskellPackages.xxhash-ffi
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/dbwi235f0kv75j5jjvqvm260m7mk95z3-xxhash-ffi-0.3.1.tar.gz
source root is xxhash-ffi-0.3.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;xxhash-ffi-0.3.1/xxhash-ffi.cabal&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-20649-1509113759/tmp.1W8lIGpMGg/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-20649-1509113759/tmp.1W8lIGpMGg/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/9hbwsc93z5nqxk8fbpixj0k6zwgnm5x6-xxhash-ffi-0.3.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/sxm2vwygc9z3nv59b1d3zxnslhcsk38p-xxhash-ffi-0.3.1-doc/share/doc/xxhash-ffi-0.3.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-20649-1509113759/tmp.1W8lIGpMGg/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/nxipvp4g3izmsfap2di5pk0v33xqrdsj-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qq5mp1pvqf56mn4xl2pss878j0v9mlm1-libffi-40/lib --extra-lib-dirs=/nix/store/qgx42dnyfv4nfdjxn23y5mc640swl8ds-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/9kk1ld4gn52mng5dq8zyrvmqxj7hxlwv-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/w5llw4xby1j9bf1x8hgzwxkkih9ipj2m-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3lwqwd9a6pks0d8cyhrsx7r7v603zqbl-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/v17xs9yhr59jqys4i6ix2bgb8w31pyw3-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/3jinbrq4mvzllbcp4323v2wmhnmn5gs0-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/iqpx31c3xw9ks5py102lmmn43kalg27d-libresolv-91-dev/include --extra-lib-dirs=/nix/store/x9qn4v6l43ncwvwvxpwgy71jmn0s4c01-libresolv-91/lib --extra-include-dirs=/nix/store/naxwx10dk5rn63b08hlni55kg2rw0j9x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/1mky5p8rvyy9q16mxvkv1xxhc30jyjz5-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/s72h42qdb3bizhqa4q2z5wn4jqnrhhwf-libutil-72/lib --extra-lib-dirs=/nix/store/5diq9g1a9975x0wd78i0m4zyh98arpmf-Csu-88/lib
Using Parsec parser
Configuring xxhash-ffi-0.3.1...
Flags chosen: pkg-config=True
Error: [Cabal-7620]
The program &#x27;pkg-config&#x27; version &gt;=0.9.0 is required but it could not be found.
</pre>

---
WARNING: Some logs were not included in this report: there were too many.

---

The rebuilds come from updating cabal2nix-unstable. `haskellPackages.xxhash-ffi` seems to be a regression here, everything else already fails on master (checked x86_64-linux only).
