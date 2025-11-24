From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] akku: 1.1.0-unstable-2024-03-03 -> 1.1.0-unstable-2025-11-08; akkuPackages: update
Date: Mon, 24 Nov 2025 11:12:07 +0000
Message-ID: <464532.c3570216523@nixpkgs.nixlore.dev>
In-Reply-To: <464532@nixpkgs.nixlore.dev>
References: <464532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464532#issuecomment-3570216523
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464532`
Commit: [`15473cac21bcab5f5ac3c33634c647747db7361d`](https://github.com/NixOS/nixpkgs/commit/15473cac21bcab5f5ac3c33634c647747db7361d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15473cac21bcab5f5ac3c33634c647747db7361d..pull/464532/head))
Merge: [`b4aeb18cc906b18a7b96ffd2e38396820b449413`](https://github.com/NixOS/nixpkgs/commit/b4aeb18cc906b18a7b96ffd2e38396820b449413)

Logs: https://github.com/HHR2020/nixpkgs-review-gha/actions/runs/19632066858

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- akkuPackages.scheme-langserver
- akkuPackages.ufo-timer
- akkuPackages.xyz-modem
- vscode-extensions.ufo5260987423.magic-scheme

  :white_check_mark: 302 packages built:

- akku
- akkuPackages.TerribleTLS
- akkuPackages.adios
- akkuPackages.aeolus
- akkuPackages.akku
- akkuPackages.akku-r7rs
- akkuPackages.arew-blake3
- akkuPackages.arew-json
- akkuPackages.arvyy-interface
- akkuPackages.arvyy-mustache
- akkuPackages.bcaine-defstruct
- akkuPackages.bcaine-format
- akkuPackages.bcaine-misc-util
- akkuPackages.bcaine-obj
- akkuPackages.bcaine-sld-stub-expand
- akkuPackages.chez-cmark
- akkuPackages.chez-csv
- akkuPackages.chez-docs
- akkuPackages.chez-gl
- akkuPackages.chez-matrices
- akkuPackages.chez-mit
- akkuPackages.chez-scmutils
- akkuPackages.chez-sockets
- akkuPackages.chez-srfi
- akkuPackages.chibi-app
- akkuPackages.chibi-assert
- akkuPackages.chibi-base64
- akkuPackages.chibi-binary-record
- akkuPackages.chibi-bytevector
- akkuPackages.chibi-char-set
- akkuPackages.chibi-char-set-boundary
- akkuPackages.chibi-config
- akkuPackages.chibi-crypto-md5
- akkuPackages.chibi-crypto-rsa
- akkuPackages.chibi-crypto-sha2
- akkuPackages.chibi-diff
- akkuPackages.chibi-edit-distance
- akkuPackages.chibi-filesystem
- akkuPackages.chibi-html-parser
- akkuPackages.chibi-irregex
- akkuPackages.chibi-iset
- akkuPackages.chibi-locale
- akkuPackages.chibi-match
- akkuPackages.chibi-math-prime
- akkuPackages.chibi-math-stats
- akkuPackages.chibi-mime
- akkuPackages.chibi-monad-environment
- akkuPackages.chibi-net-dns
- akkuPackages.chibi-net-smtp
- akkuPackages.chibi-optional
- akkuPackages.chibi-parse
- akkuPackages.chibi-pathname
- akkuPackages.chibi-quoted-printable
- akkuPackages.chibi-regexp
- akkuPackages.chibi-scribble
- akkuPackages.chibi-show
- akkuPackages.chibi-snow-commands
- akkuPackages.chibi-sqlite3
- akkuPackages.chibi-string
- akkuPackages.chibi-sxml
- akkuPackages.chibi-tar
- akkuPackages.chibi-temp-file
- akkuPackages.chibi-term-ansi
- akkuPackages.chibi-term-edit-line
- akkuPackages.chibi-test
- akkuPackages.chibi-uri
- akkuPackages.chibi-xlib
- akkuPackages.chrisoei-cint
- akkuPackages.chrisoei-test
- akkuPackages.comparators
- akkuPackages.compression
- akkuPackages.conjure
- akkuPackages.cyclone-iset
- akkuPackages.cyclone-iset-base
- akkuPackages.cyclone-iset-constructors
- akkuPackages.cyclone-iset-iterators
- akkuPackages.cyclone-iset-optimize
- akkuPackages.dollar-sign
- akkuPackages.edn
- akkuPackages.fisherro-pipe
- akkuPackages.foreign-c
- akkuPackages.generators
- akkuPackages.guile-lib
- akkuPackages.hashing
- akkuPackages.ijputils
- akkuPackages.image-formats
- akkuPackages.independentresearch-xattr
- akkuPackages.industria
- akkuPackages.ip-address
- akkuPackages.irc-protocol
- akkuPackages.iteratees
- akkuPackages.jkode-sassy
- akkuPackages.json-tools
- akkuPackages.laesare
- akkuPackages.lassik-dockerfile
- akkuPackages.lassik-shell-quote
- akkuPackages.lassik-string-inflection
- akkuPackages.lassik-trivial-tar-writer
- akkuPackages.lassik-unpack-assoc
- akkuPackages.lcs
- akkuPackages.lightweight-testing
- akkuPackages.macduffie-json
- akkuPackages.machine-code
- akkuPackages.monad
- akkuPackages.nanopass
- akkuPackages.nytpu-contracts
- akkuPackages.nytpu-getopt
- akkuPackages.okmij-ssax
- akkuPackages.oleg
- akkuPackages.onie-info
- akkuPackages.packrat
- akkuPackages.pfds
- akkuPackages.pfds-alist
- akkuPackages.pfds-bitwise
- akkuPackages.pfds-bounded-balance-tree
- akkuPackages.pfds-deque
- akkuPackages.pfds-difference-list
- akkuPackages.pfds-fector
- akkuPackages.pfds-fingertree
- akkuPackages.pfds-hash-array-mapped-trie
- akkuPackages.pfds-heap
- akkuPackages.pfds-lazy-list
- akkuPackages.pfds-list-helpers
- akkuPackages.pfds-priority-search-queue
- akkuPackages.pfds-queue
- akkuPackages.pfds-sequence
- akkuPackages.pfds-set
- akkuPackages.pfds-vector
- akkuPackages.postgresql
- akkuPackages.quickcheck
- akkuPackages.r6rs-ad
- akkuPackages.r6rs-arithmetic-fixnums
- akkuPackages.r6rs-base
- akkuPackages.r6rs-bytevectors
- akkuPackages.r6rs-control
- akkuPackages.r6rs-elf
- akkuPackages.r6rs-enums
- akkuPackages.r6rs-eval
- akkuPackages.r6rs-exceptions
- akkuPackages.r6rs-files
- akkuPackages.r6rs-hashtables
- akkuPackages.r6rs-io-simple
- akkuPackages.r6rs-lists
- akkuPackages.r6rs-monads
- akkuPackages.r6rs-mongodb
- akkuPackages.r6rs-mutable-pairs
- akkuPackages.r6rs-mutable-strings
- akkuPackages.r6rs-pffi
- akkuPackages.r6rs-programs
- akkuPackages.r6rs-protobuf
- akkuPackages.r6rs-psystem
- akkuPackages.r6rs-r5rs
- akkuPackages.r6rs-redis
- akkuPackages.r6rs-slice
- akkuPackages.r6rs-sorting
- akkuPackages.r6rs-thrift
- akkuPackages.r6rs-unicode
- akkuPackages.r6rs-unicode-reference-unicode0
- akkuPackages.r6rs-unicode-reference-unicode1
- akkuPackages.r6rs-unicode-reference-unicode2
- akkuPackages.r6rs-unicode-reference-unicode3
- akkuPackages.r6rs-unicode-reference-unicode4
- akkuPackages.r6rs-usocket
- akkuPackages.racr
- akkuPackages.rapid-and-let
- akkuPackages.rapid-assume
- akkuPackages.rapid-box
- akkuPackages.rapid-comparator
- akkuPackages.rapid-format
- akkuPackages.rapid-generator
- akkuPackages.rapid-identity
- akkuPackages.rapid-list
- akkuPackages.rapid-match
- akkuPackages.rapid-quasiquote
- akkuPackages.rapid-rbtree
- akkuPackages.rapid-receive
- akkuPackages.rapid-test
- akkuPackages.rapid-vector
- akkuPackages.rapid-vicinity
- akkuPackages.rebottled-cl-pdf
- akkuPackages.rebottled-pregexp
- akkuPackages.rebottled-pstk
- akkuPackages.rebottled-schelog
- akkuPackages.retropikzel-cgi
- akkuPackages.retropikzel-gtk-server
- akkuPackages.retropikzel-hello
- akkuPackages.retropikzel-named-pipes
- akkuPackages.retropikzel-requests
- akkuPackages.retropikzel-scgi
- akkuPackages.retropikzel-system
- akkuPackages.riastradh
- akkuPackages.robin-abbrev
- akkuPackages.robin-directory
- akkuPackages.robin-disjoint-set
- akkuPackages.robin-logger
- akkuPackages.robin-statistics
- akkuPackages.robin-text
- akkuPackages.scheme-specs
- akkuPackages.sdl2
- akkuPackages.sdl2-image
- akkuPackages.sdl2-mixer
- akkuPackages.sdl2-obj
- akkuPackages.semver
- akkuPackages.seq
- akkuPackages.slib-alist
- akkuPackages.slib-array-for-each
- akkuPackages.slib-array-interpolate
- akkuPackages.slib-byte
- akkuPackages.slib-byte-number
- akkuPackages.slib-chapter-order
- akkuPackages.slib-charplot
- akkuPackages.slib-coerce
- akkuPackages.slib-color
- akkuPackages.slib-color-space
- akkuPackages.slib-common
- akkuPackages.slib-common-lisp-time
- akkuPackages.slib-common-list-functions
- akkuPackages.slib-daylight
- akkuPackages.slib-determinant
- akkuPackages.slib-directory
- akkuPackages.slib-dynamic
- akkuPackages.slib-factor
- akkuPackages.slib-filename
- akkuPackages.slib-format
- akkuPackages.slib-fourier-transform
- akkuPackages.slib-generic-write
- akkuPackages.slib-line-io
- akkuPackages.slib-math-integer
- akkuPackages.slib-math-real
- akkuPackages.slib-minimize
- akkuPackages.slib-modular
- akkuPackages.slib-nbs-iscc
- akkuPackages.slib-posix-time
- akkuPackages.slib-pprint-file
- akkuPackages.slib-pretty-print
- akkuPackages.slib-printf
- akkuPackages.slib-queue
- akkuPackages.slib-random-inexact
- akkuPackages.slib-rationalize
- akkuPackages.slib-resene
- akkuPackages.slib-rev2-procedures
- akkuPackages.slib-saturate
- akkuPackages.slib-scanf
- akkuPackages.slib-soundex
- akkuPackages.slib-string-case
- akkuPackages.slib-string-port
- akkuPackages.slib-string-search
- akkuPackages.slib-subarray
- akkuPackages.slib-time-core
- akkuPackages.slib-time-zone
- akkuPackages.slib-topological-sort
- akkuPackages.slib-tree
- akkuPackages.slib-tzfile
- akkuPackages.slib-uri
- akkuPackages.slib-wt-tree
- akkuPackages.slib-xml-parse
- akkuPackages.spdx
- akkuPackages.spells
- akkuPackages.srfi-11
- akkuPackages.srfi-156
- akkuPackages.srfi-166
- akkuPackages.srfi-170
- akkuPackages.srfi-175
- akkuPackages.srfi-180
- akkuPackages.srfi-197
- akkuPackages.srfi-2
- akkuPackages.srfi-235
- akkuPackages.srfi-28
- akkuPackages.srfi-39
- akkuPackages.srfi-42
- akkuPackages.srfi-60
- akkuPackages.srfi-63
- akkuPackages.srfi-69
- akkuPackages.srfi-78
- akkuPackages.srfi-8
- akkuPackages.struct-pack
- akkuPackages.thunknyc-expand-braces
- akkuPackages.thunknyc-json
- akkuPackages.ufo-coroutines
- akkuPackages.ufo-match
- akkuPackages.ufo-socket
- akkuPackages.ufo-thread-pool
- akkuPackages.ufo-threaded-function
- akkuPackages.ufo-try
- akkuPackages.uuid
- akkuPackages.wak-common
- akkuPackages.wak-fmt
- akkuPackages.wak-foof-loop
- akkuPackages.wak-htmlprag
- akkuPackages.wak-irregex
- akkuPackages.wak-parscheme
- akkuPackages.wak-prometheus
- akkuPackages.wak-riastreams
- akkuPackages.wak-syn-param
- akkuPackages.wak-testeez
- akkuPackages.wak-trc-testing
- akkuPackages.wak-wt-tree
- akkuPackages.xitomatl
- akkuPackages.xunit
- akkuPackages.yasos
- akkuPackages.zabavno
- tests.writers.simple.guileR6RS

---

Error logs: `x86_64-linux`

akkuPackages.ufo-timer
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running test: ./bin/ufo-timer.sps
patching script interpreter paths in ./bin/ufo-timer.sps
./bin/ufo-timer.sps: interpreter directive changed from &quot;#!/usr/bin/env scheme-script&quot; to &quot;/nix/store/5dj5zwrv6zdh2hg6nxj6xdak4xq2wflz-chez-scheme-10.3.0/bin/scheme-script&quot;
Exception: attempt to reference unbound identifier hello at line 9, char 11 of ././bin/ufo-timer.sps</pre>

akkuPackages.xyz-modem
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running test: tests/test-xmodem.sps
patching script interpreter paths in tests/test-xmodem.sps
tests/test-xmodem.sps: interpreter directive changed from &quot;#!/usr/bin/env scheme-script&quot; to &quot;/nix/store/5dj5zwrv6zdh2hg6nxj6xdak4xq2wflz-chez-scheme-10.3.0/bin/scheme-script&quot;
Exception in rx-prog: rx program not found</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- akkuPackages.scheme-langserver
- akkuPackages.ufo-timer
- akkuPackages.wak-htmlprag
- akkuPackages.xyz-modem
- vscode-extensions.ufo5260987423.magic-scheme

  :white_check_mark: 301 packages built:

- akku
- akkuPackages.TerribleTLS
- akkuPackages.adios
- akkuPackages.aeolus
- akkuPackages.akku
- akkuPackages.akku-r7rs
- akkuPackages.arew-blake3
- akkuPackages.arew-json
- akkuPackages.arvyy-interface
- akkuPackages.arvyy-mustache
- akkuPackages.bcaine-defstruct
- akkuPackages.bcaine-format
- akkuPackages.bcaine-misc-util
- akkuPackages.bcaine-obj
- akkuPackages.bcaine-sld-stub-expand
- akkuPackages.chez-cmark
- akkuPackages.chez-csv
- akkuPackages.chez-docs
- akkuPackages.chez-gl
- akkuPackages.chez-matrices
- akkuPackages.chez-mit
- akkuPackages.chez-scmutils
- akkuPackages.chez-sockets
- akkuPackages.chez-srfi
- akkuPackages.chibi-app
- akkuPackages.chibi-assert
- akkuPackages.chibi-base64
- akkuPackages.chibi-binary-record
- akkuPackages.chibi-bytevector
- akkuPackages.chibi-char-set
- akkuPackages.chibi-char-set-boundary
- akkuPackages.chibi-config
- akkuPackages.chibi-crypto-md5
- akkuPackages.chibi-crypto-rsa
- akkuPackages.chibi-crypto-sha2
- akkuPackages.chibi-diff
- akkuPackages.chibi-edit-distance
- akkuPackages.chibi-filesystem
- akkuPackages.chibi-html-parser
- akkuPackages.chibi-irregex
- akkuPackages.chibi-iset
- akkuPackages.chibi-locale
- akkuPackages.chibi-match
- akkuPackages.chibi-math-prime
- akkuPackages.chibi-math-stats
- akkuPackages.chibi-mime
- akkuPackages.chibi-monad-environment
- akkuPackages.chibi-net-dns
- akkuPackages.chibi-net-smtp
- akkuPackages.chibi-optional
- akkuPackages.chibi-parse
- akkuPackages.chibi-pathname
- akkuPackages.chibi-quoted-printable
- akkuPackages.chibi-regexp
- akkuPackages.chibi-scribble
- akkuPackages.chibi-show
- akkuPackages.chibi-snow-commands
- akkuPackages.chibi-sqlite3
- akkuPackages.chibi-string
- akkuPackages.chibi-sxml
- akkuPackages.chibi-tar
- akkuPackages.chibi-temp-file
- akkuPackages.chibi-term-ansi
- akkuPackages.chibi-term-edit-line
- akkuPackages.chibi-test
- akkuPackages.chibi-uri
- akkuPackages.chibi-xlib
- akkuPackages.chrisoei-cint
- akkuPackages.chrisoei-test
- akkuPackages.comparators
- akkuPackages.compression
- akkuPackages.conjure
- akkuPackages.cyclone-iset
- akkuPackages.cyclone-iset-base
- akkuPackages.cyclone-iset-constructors
- akkuPackages.cyclone-iset-iterators
- akkuPackages.cyclone-iset-optimize
- akkuPackages.dollar-sign
- akkuPackages.edn
- akkuPackages.fisherro-pipe
- akkuPackages.foreign-c
- akkuPackages.generators
- akkuPackages.guile-lib
- akkuPackages.hashing
- akkuPackages.ijputils
- akkuPackages.image-formats
- akkuPackages.independentresearch-xattr
- akkuPackages.industria
- akkuPackages.ip-address
- akkuPackages.irc-protocol
- akkuPackages.iteratees
- akkuPackages.jkode-sassy
- akkuPackages.json-tools
- akkuPackages.laesare
- akkuPackages.lassik-dockerfile
- akkuPackages.lassik-shell-quote
- akkuPackages.lassik-string-inflection
- akkuPackages.lassik-trivial-tar-writer
- akkuPackages.lassik-unpack-assoc
- akkuPackages.lcs
- akkuPackages.lightweight-testing
- akkuPackages.macduffie-json
- akkuPackages.machine-code
- akkuPackages.monad
- akkuPackages.nanopass
- akkuPackages.nytpu-contracts
- akkuPackages.nytpu-getopt
- akkuPackages.okmij-ssax
- akkuPackages.oleg
- akkuPackages.onie-info
- akkuPackages.packrat
- akkuPackages.pfds
- akkuPackages.pfds-alist
- akkuPackages.pfds-bitwise
- akkuPackages.pfds-bounded-balance-tree
- akkuPackages.pfds-deque
- akkuPackages.pfds-difference-list
- akkuPackages.pfds-fector
- akkuPackages.pfds-fingertree
- akkuPackages.pfds-hash-array-mapped-trie
- akkuPackages.pfds-heap
- akkuPackages.pfds-lazy-list
- akkuPackages.pfds-list-helpers
- akkuPackages.pfds-priority-search-queue
- akkuPackages.pfds-queue
- akkuPackages.pfds-sequence
- akkuPackages.pfds-set
- akkuPackages.pfds-vector
- akkuPackages.postgresql
- akkuPackages.quickcheck
- akkuPackages.r6rs-ad
- akkuPackages.r6rs-arithmetic-fixnums
- akkuPackages.r6rs-base
- akkuPackages.r6rs-bytevectors
- akkuPackages.r6rs-control
- akkuPackages.r6rs-elf
- akkuPackages.r6rs-enums
- akkuPackages.r6rs-eval
- akkuPackages.r6rs-exceptions
- akkuPackages.r6rs-files
- akkuPackages.r6rs-hashtables
- akkuPackages.r6rs-io-simple
- akkuPackages.r6rs-lists
- akkuPackages.r6rs-monads
- akkuPackages.r6rs-mongodb
- akkuPackages.r6rs-mutable-pairs
- akkuPackages.r6rs-mutable-strings
- akkuPackages.r6rs-pffi
- akkuPackages.r6rs-programs
- akkuPackages.r6rs-protobuf
- akkuPackages.r6rs-psystem
- akkuPackages.r6rs-r5rs
- akkuPackages.r6rs-redis
- akkuPackages.r6rs-slice
- akkuPackages.r6rs-sorting
- akkuPackages.r6rs-thrift
- akkuPackages.r6rs-unicode
- akkuPackages.r6rs-unicode-reference-unicode0
- akkuPackages.r6rs-unicode-reference-unicode1
- akkuPackages.r6rs-unicode-reference-unicode2
- akkuPackages.r6rs-unicode-reference-unicode3
- akkuPackages.r6rs-unicode-reference-unicode4
- akkuPackages.r6rs-usocket
- akkuPackages.racr
- akkuPackages.rapid-and-let
- akkuPackages.rapid-assume
- akkuPackages.rapid-box
- akkuPackages.rapid-comparator
- akkuPackages.rapid-format
- akkuPackages.rapid-generator
- akkuPackages.rapid-identity
- akkuPackages.rapid-list
- akkuPackages.rapid-match
- akkuPackages.rapid-quasiquote
- akkuPackages.rapid-rbtree
- akkuPackages.rapid-receive
- akkuPackages.rapid-test
- akkuPackages.rapid-vector
- akkuPackages.rapid-vicinity
- akkuPackages.rebottled-cl-pdf
- akkuPackages.rebottled-pregexp
- akkuPackages.rebottled-pstk
- akkuPackages.rebottled-schelog
- akkuPackages.retropikzel-cgi
- akkuPackages.retropikzel-gtk-server
- akkuPackages.retropikzel-hello
- akkuPackages.retropikzel-named-pipes
- akkuPackages.retropikzel-requests
- akkuPackages.retropikzel-scgi
- akkuPackages.retropikzel-system
- akkuPackages.riastradh
- akkuPackages.robin-abbrev
- akkuPackages.robin-directory
- akkuPackages.robin-disjoint-set
- akkuPackages.robin-logger
- akkuPackages.robin-statistics
- akkuPackages.robin-text
- akkuPackages.scheme-specs
- akkuPackages.sdl2
- akkuPackages.sdl2-image
- akkuPackages.sdl2-mixer
- akkuPackages.sdl2-obj
- akkuPackages.semver
- akkuPackages.seq
- akkuPackages.slib-alist
- akkuPackages.slib-array-for-each
- akkuPackages.slib-array-interpolate
- akkuPackages.slib-byte
- akkuPackages.slib-byte-number
- akkuPackages.slib-chapter-order
- akkuPackages.slib-charplot
- akkuPackages.slib-coerce
- akkuPackages.slib-color
- akkuPackages.slib-color-space
- akkuPackages.slib-common
- akkuPackages.slib-common-lisp-time
- akkuPackages.slib-common-list-functions
- akkuPackages.slib-daylight
- akkuPackages.slib-determinant
- akkuPackages.slib-directory
- akkuPackages.slib-dynamic
- akkuPackages.slib-factor
- akkuPackages.slib-filename
- akkuPackages.slib-format
- akkuPackages.slib-fourier-transform
- akkuPackages.slib-generic-write
- akkuPackages.slib-line-io
- akkuPackages.slib-math-integer
- akkuPackages.slib-math-real
- akkuPackages.slib-minimize
- akkuPackages.slib-modular
- akkuPackages.slib-nbs-iscc
- akkuPackages.slib-posix-time
- akkuPackages.slib-pprint-file
- akkuPackages.slib-pretty-print
- akkuPackages.slib-printf
- akkuPackages.slib-queue
- akkuPackages.slib-random-inexact
- akkuPackages.slib-rationalize
- akkuPackages.slib-resene
- akkuPackages.slib-rev2-procedures
- akkuPackages.slib-saturate
- akkuPackages.slib-scanf
- akkuPackages.slib-soundex
- akkuPackages.slib-string-case
- akkuPackages.slib-string-port
- akkuPackages.slib-string-search
- akkuPackages.slib-subarray
- akkuPackages.slib-time-core
- akkuPackages.slib-time-zone
- akkuPackages.slib-topological-sort
- akkuPackages.slib-tree
- akkuPackages.slib-tzfile
- akkuPackages.slib-uri
- akkuPackages.slib-wt-tree
- akkuPackages.slib-xml-parse
- akkuPackages.spdx
- akkuPackages.spells
- akkuPackages.srfi-11
- akkuPackages.srfi-156
- akkuPackages.srfi-166
- akkuPackages.srfi-170
- akkuPackages.srfi-175
- akkuPackages.srfi-180
- akkuPackages.srfi-197
- akkuPackages.srfi-2
- akkuPackages.srfi-235
- akkuPackages.srfi-28
- akkuPackages.srfi-39
- akkuPackages.srfi-42
- akkuPackages.srfi-60
- akkuPackages.srfi-63
- akkuPackages.srfi-69
- akkuPackages.srfi-78
- akkuPackages.srfi-8
- akkuPackages.struct-pack
- akkuPackages.thunknyc-expand-braces
- akkuPackages.thunknyc-json
- akkuPackages.ufo-coroutines
- akkuPackages.ufo-match
- akkuPackages.ufo-socket
- akkuPackages.ufo-thread-pool
- akkuPackages.ufo-threaded-function
- akkuPackages.ufo-try
- akkuPackages.uuid
- akkuPackages.wak-common
- akkuPackages.wak-fmt
- akkuPackages.wak-foof-loop
- akkuPackages.wak-irregex
- akkuPackages.wak-parscheme
- akkuPackages.wak-prometheus
- akkuPackages.wak-riastreams
- akkuPackages.wak-syn-param
- akkuPackages.wak-testeez
- akkuPackages.wak-trc-testing
- akkuPackages.wak-wt-tree
- akkuPackages.xitomatl
- akkuPackages.xunit
- akkuPackages.yasos
- akkuPackages.zabavno
- tests.writers.simple.guileR6RS

---

Error logs: `aarch64-linux`

akkuPackages.ufo-timer
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running test: ./bin/ufo-timer.sps
patching script interpreter paths in ./bin/ufo-timer.sps
./bin/ufo-timer.sps: interpreter directive changed from &quot;#!/usr/bin/env scheme-script&quot; to &quot;/nix/store/4zr69bs37ns9gscf0ydkadrp2sanw8qk-chez-scheme-10.3.0/bin/scheme-script&quot;
Exception: attempt to reference unbound identifier hello at line 9, char 11 of ././bin/ufo-timer.sps</pre>

akkuPackages.wak-htmlprag
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running test: tests/test-htmlprag.sps
Exception: (while loading libc.so) /nix/store/89n0gcl1yjp37ycca45rn50h7lms5p6f-glibc-2.40-66/lib/libc.so: invalid ELF header</pre>

akkuPackages.xyz-modem
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running test: tests/test-xmodem.sps
patching script interpreter paths in tests/test-xmodem.sps
tests/test-xmodem.sps: interpreter directive changed from &quot;#!/usr/bin/env scheme-script&quot; to &quot;/nix/store/4zr69bs37ns9gscf0ydkadrp2sanw8qk-chez-scheme-10.3.0/bin/scheme-script&quot;
Exception in rx-prog: rx program not found</pre>
