From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: stackage LTS 24.35 -> LTS 24.36
Date: Fri, 10 Apr 2026 09:31:31 +0000
Message-ID: <508558.c4222552495@nixpkgs.nixlore.dev>
In-Reply-To: <508558@nixpkgs.nixlore.dev>
References: <508558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508558#issuecomment-4222552495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508558 --skip-package-regex haskellPackages.cl3.*`
Commit: `8618bb50f0f52f4b285055fcf4ff93ae5c9401fb`

---
### `x86_64-linux`

  :x: 40 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- futhark
- haskellPackages.checked-literals
- haskellPackages.diagnostician
- haskellPackages.diagnostician.doc
- haskellPackages.fnotation
- haskellPackages.fnotation.doc
- haskellPackages.futhark
- haskellPackages.hakyll-diagrams
- haskellPackages.hakyll-diagrams.doc
- haskellPackages.hslua-annotations
- haskellPackages.hslua-annotations.doc
- haskellPackages.miso-aeson
- haskellPackages.miso-aeson.doc
- haskellPackages.miso-from-html
- haskellPackages.miso-from-html.doc
- haskellPackages.miso-optics
- haskellPackages.miso-optics.doc
- haskellPackages.pg-schema
- haskellPackages.pg-schema.doc
- haskellPackages.postgresql-simple-postgresql-types
- haskellPackages.postgresql-simple-postgresql-types.doc
- haskellPackages.postgresql-types
- haskellPackages.shake-futhark
- haskellPackages.shake-futhark.doc
- haskellPackages.stacker
- haskellPackages.stacker.data
- haskellPackages.stacker.doc
- haskellPackages.tower-hs
- haskellPackages.tower-hs.doc
- haskellPackages.yesod-vite
- haskellPackages.yesod-vite.doc
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python314Packages.datalad-gooey
- python314Packages.datalad-gooey.dist
- python314Packages.datalad-next
- python314Packages.datalad-next.dist
- smlfut

  :white_check_mark: 427 packages built:

- all-cabal-hashes
- bench
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- dhall-bash
- dhall-nix
- diagrams-builder
- echidna
- fffuu
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc (haskellPackages.git-annex.doc)
- haskell.package-list
- haskellPackages.A-gent
- haskellPackages.A-gent.doc
- haskellPackages.Chart-diagrams
- haskellPackages.Chart-diagrams.data
- haskellPackages.Chart-diagrams.doc
- haskellPackages.Chart-tests
- haskellPackages.Chart-tests.doc
- haskellPackages.HasBigDecimal
- haskellPackages.HasBigDecimal.doc
- haskellPackages.LPFP
- haskellPackages.LPFP.doc
- haskellPackages.PenroseKiteDart
- haskellPackages.PenroseKiteDart.doc
- haskellPackages.SVGFonts
- haskellPackages.SVGFonts.data
- haskellPackages.SVGFonts.doc
- haskellPackages.accelerate
- haskellPackages.accelerate-io
- haskellPackages.accelerate-io-serialise
- haskellPackages.accelerate-io-serialise.doc
- haskellPackages.accelerate-io.doc
- haskellPackages.accelerate.doc
- haskellPackages.aeson-match-qq
- haskellPackages.aeson-match-qq.doc
- haskellPackages.aeson-value-qq
- haskellPackages.aeson-value-qq.doc
- haskellPackages.aivika-experiment-diagrams
- haskellPackages.aivika-experiment-diagrams.doc
- haskellPackages.algebraic-graphs-io
- haskellPackages.algebraic-graphs-io.doc
- haskellPackages.arbor-datadog
- haskellPackages.arbor-datadog.doc
- haskellPackages.async-refresh
- haskellPackages.async-refresh-tokens
- haskellPackages.async-refresh-tokens.doc
- haskellPackages.async-refresh.doc
- haskellPackages.ban-instance
- haskellPackages.ban-instance.doc
- haskellPackages.bench
- haskellPackages.bench-show
- haskellPackages.bench-show.doc
- haskellPackages.bench.doc
- haskellPackages.bhoogle
- haskellPackages.bhoogle.doc
- haskellPackages.blake3
- haskellPackages.blake3.doc
- haskellPackages.breve
- haskellPackages.breve.data
- haskellPackages.breve.doc
- haskellPackages.buffer-builder
- haskellPackages.buffer-builder.doc
- haskellPackages.cabal-hoogle
- haskellPackages.cabal-hoogle.doc
- haskellPackages.changeset
- haskellPackages.changeset-containers
- haskellPackages.changeset-containers.doc
- haskellPackages.changeset-lens
- haskellPackages.changeset-lens.doc
- haskellPackages.changeset-reflex
- haskellPackages.changeset-reflex.doc
- haskellPackages.changeset.doc
- haskellPackages.classy-prelude-yesod
- haskellPackages.classy-prelude-yesod.doc
- haskellPackages.coco
- haskellPackages.coco.doc
- haskellPackages.colour-accelerate
- haskellPackages.colour-accelerate.doc
- haskellPackages.contra-tracer
- haskellPackages.contra-tracer.doc
- haskellPackages.core-webserver-servant
- haskellPackages.core-webserver-servant.doc
- haskellPackages.core-webserver-warp
- haskellPackages.core-webserver-warp.doc
- haskellPackages.criterion
- haskellPackages.criterion-measurement
- haskellPackages.criterion-measurement.doc
- haskellPackages.criterion.data
- haskellPackages.criterion.doc
- haskellPackages.crucible-syntax
- haskellPackages.crucible-syntax.doc
- haskellPackages.crypton-conduit
- haskellPackages.crypton-conduit.doc
- haskellPackages.deltaq
- haskellPackages.deltaq.doc
- haskellPackages.dhall-bash
- haskellPackages.dhall-bash.doc
- haskellPackages.dhall-nix
- haskellPackages.dhall-nix.doc
- haskellPackages.diagrams
- haskellPackages.diagrams-braille
- haskellPackages.diagrams-braille.doc
- haskellPackages.diagrams-builder
- haskellPackages.diagrams-builder.doc
- haskellPackages.diagrams-cairo
- haskellPackages.diagrams-cairo.doc
- haskellPackages.diagrams-canvas
- haskellPackages.diagrams-canvas.doc
- haskellPackages.diagrams-contrib
- haskellPackages.diagrams-contrib.doc
- haskellPackages.diagrams-core
- haskellPackages.diagrams-core.doc
- haskellPackages.diagrams-gi-cairo
- haskellPackages.diagrams-gi-cairo.doc
- haskellPackages.diagrams-graphviz
- haskellPackages.diagrams-graphviz.doc
- haskellPackages.diagrams-gtk
- haskellPackages.diagrams-gtk.doc
- haskellPackages.diagrams-input
- haskellPackages.diagrams-input.doc
- haskellPackages.diagrams-lib
- haskellPackages.diagrams-lib.doc
- haskellPackages.diagrams-pandoc
- haskellPackages.diagrams-pandoc.doc
- haskellPackages.diagrams-pgf
- haskellPackages.diagrams-pgf.doc
- haskellPackages.diagrams-postscript
- haskellPackages.diagrams-postscript.doc
- haskellPackages.diagrams-rasterific
- haskellPackages.diagrams-rasterific.doc
- haskellPackages.diagrams-svg
- haskellPackages.diagrams-svg.doc
- haskellPackages.discrimination
- haskellPackages.discrimination.doc
- haskellPackages.dual-tree
- haskellPackages.dual-tree.doc
- haskellPackages.env-guard
- haskellPackages.env-guard.doc
- haskellPackages.fluffy
- haskellPackages.fluffy.data
- haskellPackages.fluffy.doc
- haskellPackages.fx
- haskellPackages.fx.doc
- haskellPackages.genvalidity-criterion
- haskellPackages.genvalidity-criterion.doc
- haskellPackages.ghc-debug-brick
- haskellPackages.ghc-debug-brick.bin
- haskellPackages.ghc-debug-brick.doc
- haskellPackages.ghc-debug-client
- haskellPackages.ghc-debug-client.doc
- haskellPackages.github-release
- haskellPackages.github-release.doc
- haskellPackages.gitrev-typed
- haskellPackages.gitrev-typed.doc
- haskellPackages.gpio
- haskellPackages.gpio.doc
- haskellPackages.grpc-spec
- haskellPackages.grpc-spec.doc
- haskellPackages.gtk-sni-tray
- haskellPackages.gtk-sni-tray.doc
- haskellPackages.hashtable-benchmark
- haskellPackages.hashtable-benchmark.doc
- haskellPackages.haskseg
- haskellPackages.haskseg.doc
- haskellPackages.hasqlator-mysql
- haskellPackages.hasqlator-mysql.doc
- haskellPackages.hb3sum
- haskellPackages.hb3sum.doc
- haskellPackages.hell
- haskellPackages.hell.doc
- haskellPackages.hevm
- haskellPackages.hip
- haskellPackages.hip.doc
- haskellPackages.hledger-interest
- haskellPackages.hledger-interest.doc
- haskellPackages.hledger-web
- haskellPackages.hledger-web.doc
- haskellPackages.hoogle
- haskellPackages.hoogle.data
- haskellPackages.hoogle.doc
- haskellPackages.hora
- haskellPackages.hora.doc
- haskellPackages.hprox
- haskellPackages.hprox.doc
- haskellPackages.hspec-tmp-proc
- haskellPackages.hspec-tmp-proc.doc
- haskellPackages.http-download
- haskellPackages.http-download.doc
- haskellPackages.hyper-extra
- haskellPackages.hyper-extra.doc
- haskellPackages.ihaskell-diagrams
- haskellPackages.ihaskell-diagrams.doc
- haskellPackages.jord
- haskellPackages.jord.doc
- haskellPackages.jump
- haskellPackages.jump.doc
- haskellPackages.keter
- haskellPackages.keter.doc
- haskellPackages.keyed-vals-redis
- haskellPackages.keyed-vals-redis.doc
- haskellPackages.lambdabot
- haskellPackages.lambdabot-haskell-plugins
- haskellPackages.lambdabot-haskell-plugins.doc
- haskellPackages.lambdabot.data
- haskellPackages.lambdabot.doc
- haskellPackages.layoutz
- haskellPackages.layoutz.doc
- haskellPackages.live-stats
- haskellPackages.live-stats.doc
- haskellPackages.llama-cpp-haskell
- haskellPackages.llama-cpp-haskell.doc
- haskellPackages.mega-sdist
- haskellPackages.mega-sdist.doc
- haskellPackages.midi-music-box
- haskellPackages.midi-music-box.doc
- haskellPackages.mighttpd2
- haskellPackages.mighttpd2.bin
- haskellPackages.mighttpd2.data
- haskellPackages.mighttpd2.doc
- haskellPackages.monad-bayes
- haskellPackages.monad-bayes.data
- haskellPackages.monad-bayes.doc
- haskellPackages.monad-effect
- haskellPackages.monad-effect.doc
- haskellPackages.mpd-current-json
- haskellPackages.mpd-current-json.doc
- haskellPackages.mwc-random-accelerate
- haskellPackages.mwc-random-accelerate.doc
- haskellPackages.myers-diff
- haskellPackages.myers-diff.doc
- haskellPackages.mysql-haskell
- haskellPackages.mysql-haskell-nem
- haskellPackages.mysql-haskell-nem.doc
- haskellPackages.mysql-haskell.doc
- haskellPackages.ngram
- haskellPackages.ngram.doc
- haskellPackages.nix-deploy
- haskellPackages.nix-deploy.doc
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.normalize
- haskellPackages.normalize.doc
- haskellPackages.notifications-tray-icon
- haskellPackages.notifications-tray-icon.data
- haskellPackages.notifications-tray-icon.doc
- haskellPackages.notion-client
- haskellPackages.notion-client.doc
- haskellPackages.optparse-generic
- haskellPackages.optparse-generic.doc
- haskellPackages.optparse-th
- haskellPackages.optparse-th.doc
- haskellPackages.package-version
- haskellPackages.package-version.doc
- haskellPackages.pantry
- haskellPackages.pantry_0_11_2
- haskellPackages.password-aeson
- haskellPackages.password-aeson.doc
- haskellPackages.password-http-api-data
- haskellPackages.password-http-api-data.doc
- haskellPackages.password-persistent
- haskellPackages.password-persistent.doc
- haskellPackages.perceptual-hash
- haskellPackages.perceptual-hash.data
- haskellPackages.perceptual-hash.doc
- haskellPackages.perf
- haskellPackages.perf.doc
- haskellPackages.ping-wrapper
- haskellPackages.ping-wrapper.doc
- haskellPackages.postgres-websockets
- postgres-websockets (haskellPackages.postgres-websockets.bin, postgres-websockets.bin, postgres-websockets.doc)
- haskellPackages.postgres-websockets.doc
- haskellPackages.postgresql-operation-counting
- haskellPackages.postgresql-operation-counting.doc
- haskellPackages.postgresql-types-algebra
- haskellPackages.postgresql-types-algebra.doc
- haskellPackages.prelate
- haskellPackages.prelate.doc
- haskellPackages.prettychart
- haskellPackages.prettychart.doc
- haskellPackages.proto-lens-protobuf-types
- haskellPackages.proto-lens-protobuf-types.doc
- haskellPackages.proto-lens-setup
- haskellPackages.proto-lens-setup.doc
- haskellPackages.proto3-suite
- haskellPackages.proto3-suite.data
- haskellPackages.proto3-suite.doc
- haskellPackages.raaz
- haskellPackages.raaz.data
- haskellPackages.require
- haskellPackages.require.doc
- haskellPackages.rhine
- haskellPackages.rhine-bayes
- haskellPackages.rhine-bayes.doc
- haskellPackages.rhine-gloss
- haskellPackages.rhine-gloss.doc
- haskellPackages.rhine-terminal
- haskellPackages.rhine-terminal.doc
- haskellPackages.rhine.data
- haskellPackages.rhine.doc
- haskellPackages.sbp2udp
- haskellPackages.sbp2udp.doc
- haskellPackages.scotty-tls
- haskellPackages.scotty-tls.doc
- haskellPackages.shake-bench
- haskellPackages.shake-bench.doc
- haskellPackages.shannon-fano
- haskellPackages.shannon-fano.doc
- haskellPackages.shapes-math
- haskellPackages.shapes-math.doc
- haskellPackages.shared-resource-cache
- haskellPackages.shared-resource-cache.doc
- haskellPackages.soap-tls
- haskellPackages.soap-tls.doc
- haskellPackages.spacecookie
- haskellPackages.spacecookie.doc
- haskellPackages.stack
- haskellPackages.stack.doc
- haskellPackages.status-notifier-item
- haskellPackages.status-notifier-item.doc
- haskellPackages.stim-parser
- haskellPackages.stim-parser.doc
- haskellPackages.streaming-histogram
- haskellPackages.streaming-histogram.doc
- haskellPackages.suavemente
- haskellPackages.suavemente.doc
- haskellPackages.sym-plot
- haskellPackages.sym-plot.doc
- haskellPackages.symplectic-chp
- haskellPackages.symplectic-chp.doc
- haskellPackages.taffybar
- haskellPackages.taffybar.data
- haskellPackages.tar-conduit
- haskellPackages.tar-conduit.doc
- haskellPackages.telegram-bot-simple
- haskellPackages.telegram-bot-simple.doc
- haskellPackages.temporal-api-protos
- haskellPackages.temporal-api-protos.doc
- haskellPackages.tensorflow-opgen
- haskellPackages.tensorflow-opgen.doc
- haskellPackages.tensorflow-proto
- haskellPackages.tensorflow-proto.doc
- haskellPackages.terraform-http-backend-pass
- haskellPackages.terraform-http-backend-pass.doc
- haskellPackages.testcontainers
- haskellPackages.testcontainers-postgresql
- haskellPackages.testcontainers-postgresql.doc
- haskellPackages.testcontainers.doc
- haskellPackages.timezone-olson
- haskellPackages.timezone-olson-th
- haskellPackages.timezone-olson-th.doc
- haskellPackages.timezone-olson.doc
- haskellPackages.timezone-series
- haskellPackages.timezone-series.doc
- haskellPackages.tinycheck
- haskellPackages.tinycheck.doc
- haskellPackages.tmp-proc
- haskellPackages.tmp-proc-postgres
- haskellPackages.tmp-proc-postgres.doc
- haskellPackages.tmp-proc-rabbitmq
- haskellPackages.tmp-proc-rabbitmq.doc
- haskellPackages.tmp-proc-redis
- haskellPackages.tmp-proc-redis.doc
- haskellPackages.tmp-proc.data
- haskellPackages.tmp-proc.doc
- haskellPackages.trackit
- haskellPackages.trackit.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- haskellPackages.utxorpc
- haskellPackages.utxorpc.doc
- haskellPackages.variant
- haskellPackages.variant.doc
- haskellPackages.wai-cli
- haskellPackages.wai-cli.doc
- haskellPackages.wai-middleware-delegate
- haskellPackages.wai-middleware-delegate.doc
- haskellPackages.warp-tls
- haskellPackages.warp-tls.doc
- haskellPackages.web-rep
- haskellPackages.web-rep.doc
- haskellPackages.weigh
- haskellPackages.weigh.doc
- haskellPackages.wled-json
- haskellPackages.wled-json.doc
- haskellPackages.wlsunset-sni
- haskellPackages.wlsunset-sni.doc
- haskellPackages.wordchoice
- haskellPackages.wordchoice.doc
- haskellPackages.xmobar
- xmobar (haskellPackages.xmobar.bin, xmobar.bin, xmobar.doc)
- haskellPackages.xmobar.doc
- haskellPackages.yesod-auth-simple
- haskellPackages.yesod-auth-simple.doc
- haskellPackages.yesod-bin
- haskellPackages.yesod-bin.doc
- haskellPackages.yesod-static
- haskellPackages.yesod-static.doc
- hledger-interest
- hledger-web
- ihaskell
- lambdabot
- lambdabot.data
- lambdabot.doc
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.lix_2_93.nix-serve-ng
- lixPackageSets.stable.nix-serve-ng (lixPackageSets.lix_2_94.nix-serve-ng)
- nix-deploy
- nix-serve-ng
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python314Packages.datalad
- python314Packages.datalad.dist
- python314Packages.git-annex-adapter
- python314Packages.git-annex-adapter.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- spacecookie
- stack
- taffybar
- tamarin-prover
- update-nix-fetchgit

---

Error logs: `x86_64-linux`

futhark
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.XWYhGfdWQ8/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.XWYhGfdWQ8/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/a1jy1gzr37gzqf03acbh145f2rvaav43-futhark-0.25.37 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.XWYhGfdWQ8/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring futhark-0.25.37...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    futhark-server &gt;=1.3.3.0
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.checked-literals
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.7frqfDmr1s/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.7frqfDmr1s/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/q5vin11l4npwgn82vwiqzqia4qw1gg8q-checked-literals-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.7frqfDmr1s/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/kxgl0alp6qaf3njr9pfz5ayw8gilnzib-ghc-9.10.3/lib
Using Parsec parser
Configuring checked-literals-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    ghc-typelits-extra &gt;=0.5 &amp;&amp; &lt;0.6,
    ghc-typelits-knownnat &gt;=0.8 &amp;&amp; &lt;0.9,
    ghc-typelits-natnormalise &gt;=0.9 &amp;&amp; &lt;0.10
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.diagnostician
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.iZ5gbwBJTH/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.iZ5gbwBJTH/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/493lx9yahd8sjaqiflkp7gd6x2fp425i-diagnostician-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/97b0vjllvsa008f6zhg9irraq9g7kn5r-diagnostician-0.1.0.0-doc/share/doc/diagnostician-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.iZ5gbwBJTH/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring diagnostician-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4.21.0.0 &amp;&amp; &lt;4.22
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.futhark
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.wsGohDekeb/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.wsGohDekeb/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/6037kpgdgazys51ixqs1fxl36c3r7rms-futhark-0.25.37 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.wsGohDekeb/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring futhark-0.25.37...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    futhark-server &gt;=1.3.3.0
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.hakyll-diagrams
<pre>[1 of 1] Compiling Hakyll.Web.Pandoc.Diagrams ( src/Hakyll/Web/Pandoc/Diagrams.hs, dist/build/Hakyll/Web/Pandoc/Diagrams.p_o )
Preprocessing test suite &#x27;hakyll-diagrams-test&#x27; for hakyll-diagrams-0.1.0.2...
Building test suite &#x27;hakyll-diagrams-test&#x27; for hakyll-diagrams-0.1.0.2...
[1 of 3] Compiling HTMLSVGCompare   ( test/HTMLSVGCompare.hs, dist/build/hakyll-diagrams-test/hakyll-diagrams-test-tmp/HTMLSVGCompare.o )
[2 of 3] Compiling Util             ( test/Util.hs, dist/build/hakyll-diagrams-test/hakyll-diagrams-test-tmp/Util.o )
test/Util.hs:36:3: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘(Provider, [Identifier])’ with ‘Provider’
      Expected: IO Provider
        Actual: IO (Provider, [Identifier])
    • In the expression:
        newProvider store (const $ return False)
          $ providerDirectory testConfiguration
      In an equation for ‘newTestProvider’:
          newTestProvider store
            = newProvider store (const $ return False)
                $ providerDirectory testConfiguration
   |
36 |   newProvider store (const $ return False) $
   |   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
</pre>

haskellPackages.hslua-annotations
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.1YFNPIIZmj/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.1YFNPIIZmj/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/gnqzpkbvppvb38gyj67zw3rh36ih7ga0-hslua-annotations-0.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/m6d9ifi3x5mhn4cx7bl6jn2mr9lmn810-hslua-annotations-0.1.0-doc/share/doc/hslua-annotations-0.1.0 --with-gcc=gcc --package-db=/build/tmp.1YFNPIIZmj/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring hslua-annotations-0.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hslua-module-path &gt;=1.2 &amp;&amp; &lt;1.3,
    hslua-module-version &gt;=1.2 &amp;&amp; &lt;1.3,
    hslua-packaging &gt;=2.4 &amp;&amp; &lt;2.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.miso-aeson
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.YksKIgHeC4/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.YksKIgHeC4/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/wm859lv60bybmc6yym60knzmklf8aa88-miso-aeson-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/4c61dg530fjg8kbgk50ld57rx865sgx9-miso-aeson-0.1.0.0-doc/share/doc/miso-aeson-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.YksKIgHeC4/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring miso-aeson-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    miso &gt;=1.9 &amp;&amp; &lt;1.10
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.miso-from-html
<pre>    Could not find module ‘Miso.Navigator’.
    Use -v to see a list of the files searched for.
   |
14 | import           Miso.Navigator
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

app/Main.hs:15:1: error: [8;;https://errors.haskell.org/messages/GHC-87110GHC-871108;;]
    Could not find module ‘Miso.Lens’.
    Use -v to see a list of the files searched for.
   |
15 | import           Miso.Lens hiding (set)
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

app/Main.hs:18:1: error: [8;;https://errors.haskell.org/messages/GHC-87110GHC-871108;;]
    Could not find module ‘Miso.CSS’.
    Use -v to see a list of the files searched for.
   |
18 | import qualified Miso.CSS as CSS
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.miso-optics
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.99mvp3cUcn/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.99mvp3cUcn/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/p0z5qdxicd5knj2i2q2nd71q7bkhi2ji-miso-optics-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/507lhmpr32z452b9czcplyilgzvahdsd-miso-optics-0.1.0.0-doc/share/doc/miso-optics-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.99mvp3cUcn/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring miso-optics-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    miso &gt;=1.9 &amp;&amp; &lt;1.10
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.pg-schema
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.3HmgpID2vA/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.3HmgpID2vA/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/yvf697qya9va2wdr8aahhv6wz91kwnmq-pg-schema-0.6.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/sn6hwkqij7590f7yfih8wc56wb7qp7r6-pg-schema-0.6.0.0-doc/share/doc/pg-schema-0.6.0.0 --with-gcc=gcc --package-db=/build/tmp.3HmgpID2vA/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring pg-schema-0.6.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4.21.0 &amp;&amp; &lt;4.22, directory &gt;=1.3.9 &amp;&amp; &lt;1.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.postgresql-types
<pre>       docker: readCreateProcessWithExitCode: posix_spawnp: does not exist (No such file or directory)
       (after 1 test)

  To rerun use: --match &quot;/postgres:14/extraFloatDigits: 3/poolSize: 100/Bit 1/IsScalar/bit/Encoding via textualEncoder/And decoding via textualDecoder/Should produce the original value/&quot; --seed 357887299

  src/integration-tests/Main.hs:138:46:
  3) postgres:9, extraFloatDigits: 3, poolSize: 100, Bit 0, IsScalar, bit, Encoding via textualEncoder, And decoding via binaryDecoder, Should produce the original value
       uncaught exception: IOException of type NoSuchThing
       docker: readCreateProcessWithExitCode: posix_spawnp: does not exist (No such file or directory)
       (after 1 test)

  To rerun use: --match &quot;/postgres:9/extraFloatDigits: 3/poolSize: 100/Bit 0/IsScalar/bit/Encoding via textualEncoder/And decoding via binaryDecoder/Should produce the original value/&quot; --seed 357887299

Randomized with seed 357887299

Finished in 0.1921 seconds
1008 examples, 3 failures, 1005 pending
Test suite integration-tests: FAIL
Test suite logged to: dist/test/postgresql-types-0.1.3.2-integration-tests.log
1 of 2 test suites (1 of 2 test cases) passed.</pre>

haskellPackages.stacker
<pre>Building test suite &#x27;stacker-test&#x27; for stacker-0.0.0.0...
[1 of 3] Compiling TestBump         ( test/TestBump.hs, dist/build/stacker-test/stacker-test-tmp/TestBump.o )
[2 of 3] Compiling TestDryRun       ( test/TestDryRun.hs, dist/build/stacker-test/stacker-test-tmp/TestDryRun.o )
[3 of 3] Compiling Main             ( test/Main.hs, dist/build/stacker-test/stacker-test-tmp/Main.o )
[4 of 4] Linking dist/build/stacker-test/stacker-test
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running 1 test suites...
Test suite stacker-test: RUNNING...
stacker-test: /homeless-shelter: createDirectory: permission denied (Permission denied)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:315:19 in ghc-internal:GHC.Internal.IO.Exception
  ioException, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:319:20 in ghc-internal:GHC.Internal.IO.Exception

Test suite stacker-test: FAIL
Test suite logged to: dist/test/stacker-0.0.0.0-stacker-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.tower-hs
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.3Knpx1YmUH/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.3Knpx1YmUH/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/mr344nwsdv26ihyzxrpibs2l0y7dz1s3-tower-hs-0.3.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/nkr49pm8rhibbfjpdlkk8ixv2zpvwrvg-tower-hs-0.3.0.1-doc/share/doc/tower-hs-0.3.0.1 --with-gcc=gcc --package-db=/build/tmp.3Knpx1YmUH/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring tower-hs-0.3.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.15
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

haskellPackages.yesod-vite
<pre>setupCompileFlags: -package-db=/build/tmp.dUyvsHCdyM/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.dUyvsHCdyM/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/grr524i4fljqmys9j33lpnrs8vjyqkz9-yesod-vite-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/j9fldb74lblisviba4d1a17ma9aj7r1z-yesod-vite-0.1.0.0-doc/share/doc/yesod-vite-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.dUyvsHCdyM/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring yesod-vite-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    aeson &gt;=2.1.2.1 &amp;&amp; &lt;2.2,
    base &gt;=4.18.3.0 &amp;&amp; &lt;4.19,
    bytestring &gt;=0.11.5.4 &amp;&amp; &lt;0.12,
    containers &gt;=0.6.7 &amp;&amp; &lt;0.7,
    text &gt;=2.0.2 &amp;&amp; &lt;2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>

python313Packages.datalad-next
<pre>INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad.core.local.save:log.py:436 Total: processed result for /build/datalad_temp__test_gitannexm4vdzfgt
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad.core.local.save:log.py:436 Total: done
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/n2vzacs7k5lsykv8v4dwbh27ka90y8f5-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/n2vzacs7k5lsykv8v4dwbh27ka90y8f5-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/n2vzacs7k5lsykv8v4dwbh27ka90y8f5-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/n2vzacs7k5lsykv8v4dwbh27ka90y8f5-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_gitannex_local - datalad.runner.exception.CommandError: CommandError: &#x27;git -c diff.ignoreSub...
= 1 failed, 308 passed, 47 skipped, 38 deselected, 2 warnings in 184.75s (0:03:04) =</pre>

python314Packages.datalad-next
<pre>INFO     datalad.core.local.save:log.py:436 Total: done
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/7vl0bimiafbia9v5r91q2s0bq67na6li-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/7vl0bimiafbia9v5r91q2s0bq67na6li-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/7vl0bimiafbia9v5r91q2s0bq67na6li-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/7vl0bimiafbia9v5r91q2s0bq67na6li-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

datalad_next/patches/tests/test_patched_ria_ora.py::test_push_url
  /build/source/datalad_next/patches/tests/test_patched_ria_ora.py:803: DeprecationWarning: pathlib.PurePath.as_uri() is deprecated and scheduled for removal in Python 3.19. Use pathlib.Path.as_uri().
    store_url = &quot;ria+{}&quot;.format(ppp_store.as_uri())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_gitannex_local - datalad.runner.exception.CommandError: CommandError: &#x27;git -c diff.ignoreSub...
= 1 failed, 308 passed, 47 skipped, 38 deselected, 3 warnings in 186.99s (0:03:06) =</pre>
