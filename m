From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.{either,hashcons,irmin-watcher,lacaml,ladspa}: small cleaning
Date: Wed, 26 Nov 2025 11:34:33 +0000
Message-ID: <465149.c3580899426@nixpkgs.nixlore.dev>
In-Reply-To: <465149@nixpkgs.nixlore.dev>
References: <465149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465149#issuecomment-3580899426
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465149`
Commit: [`e4bea0f1c3e11990bdb7d8ad929fb30efc83dbdb`](https://github.com/NixOS/nixpkgs/commit/e4bea0f1c3e11990bdb7d8ad929fb30efc83dbdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4bea0f1c3e11990bdb7d8ad929fb30efc83dbdb..pull/465149/head))
Merge: [`080751574fa1fc2e6428ec4f2f153be47e5c9772`](https://github.com/NixOS/nixpkgs/commit/080751574fa1fc2e6428ec4f2f153be47e5c9772)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/19699977846

---
### `x86_64-linux`

  :white_check_mark: 69 packages built:

- docfd
- liquidsoap
- msat
- ocaml-pds
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.cooltt
- ocamlPackages.data-encoding
- ocamlPackages.decoders
- ocamlPackages.decoders-bencode
- ocamlPackages.decoders-cbor
- ocamlPackages.decoders-ezjsonm
- ocamlPackages.decoders-ezxmlm
- ocamlPackages.decoders-jsonaf
- ocamlPackages.decoders-jsonm
- ocamlPackages.decoders-msgpck
- ocamlPackages.decoders-sexplib
- ocamlPackages.decoders-yojson
- ocamlPackages.domainslib
- ocamlPackages.dscheck
- ocamlPackages.dssi
- ocamlPackages.either
- ocamlPackages.hashcons
- ocamlPackages.index
- ocamlPackages.irmin
- ocamlPackages.irmin-chunk
- ocamlPackages.irmin-containers
- ocamlPackages.irmin-fs
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.irmin-pack
- ocamlPackages.irmin-test
- ocamlPackages.irmin-tezos
- ocamlPackages.irmin-watcher
- ocamlPackages.jose
- ocamlPackages.lacaml
- ocamlPackages.ladspa
- ocamlPackages.letters
- ocamlPackages.msat
- ocamlPackages.multicore-magic-dscheck
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.oidc
- ocamlPackages.oseq
- ocamlPackages.phylogenetics
- ocamlPackages.ppx_irmin
- ocamlPackages.ppx_repr
- ocamlPackages.repr
- ocamlPackages.saturn
- ocamlPackages.tsort
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- seppo
- slipshow
- soupault

---
### `aarch64-linux`

  :white_check_mark: 69 packages built:

- docfd
- liquidsoap
- msat
- ocaml-pds
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.cooltt
- ocamlPackages.data-encoding
- ocamlPackages.decoders
- ocamlPackages.decoders-bencode
- ocamlPackages.decoders-cbor
- ocamlPackages.decoders-ezjsonm
- ocamlPackages.decoders-ezxmlm
- ocamlPackages.decoders-jsonaf
- ocamlPackages.decoders-jsonm
- ocamlPackages.decoders-msgpck
- ocamlPackages.decoders-sexplib
- ocamlPackages.decoders-yojson
- ocamlPackages.domainslib
- ocamlPackages.dscheck
- ocamlPackages.dssi
- ocamlPackages.either
- ocamlPackages.hashcons
- ocamlPackages.index
- ocamlPackages.irmin
- ocamlPackages.irmin-chunk
- ocamlPackages.irmin-containers
- ocamlPackages.irmin-fs
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.irmin-pack
- ocamlPackages.irmin-test
- ocamlPackages.irmin-tezos
- ocamlPackages.irmin-watcher
- ocamlPackages.jose
- ocamlPackages.lacaml
- ocamlPackages.ladspa
- ocamlPackages.letters
- ocamlPackages.msat
- ocamlPackages.multicore-magic-dscheck
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.oidc
- ocamlPackages.oseq
- ocamlPackages.phylogenetics
- ocamlPackages.ppx_irmin
- ocamlPackages.ppx_repr
- ocamlPackages.repr
- ocamlPackages.saturn
- ocamlPackages.tsort
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- seppo
- slipshow
- soupault

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.jose
- ocamlPackages.letters
- ocamlPackages.oidc
- seppo
- slipshow

  :white_check_mark: 58 packages built:

- docfd
- msat
- ocaml-pds
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.cooltt
- ocamlPackages.data-encoding
- ocamlPackages.decoders
- ocamlPackages.decoders-bencode
- ocamlPackages.decoders-cbor
- ocamlPackages.decoders-ezjsonm
- ocamlPackages.decoders-ezxmlm
- ocamlPackages.decoders-jsonaf
- ocamlPackages.decoders-jsonm
- ocamlPackages.decoders-msgpck
- ocamlPackages.decoders-sexplib
- ocamlPackages.decoders-yojson
- ocamlPackages.domainslib
- ocamlPackages.dscheck
- ocamlPackages.either
- ocamlPackages.hashcons
- ocamlPackages.index
- ocamlPackages.irmin
- ocamlPackages.irmin-chunk
- ocamlPackages.irmin-containers
- ocamlPackages.irmin-fs
- ocamlPackages.irmin-mirage
- ocamlPackages.irmin-pack
- ocamlPackages.irmin-test
- ocamlPackages.irmin-tezos
- ocamlPackages.irmin-watcher
- ocamlPackages.lacaml
- ocamlPackages.ladspa
- ocamlPackages.msat
- ocamlPackages.multicore-magic-dscheck
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.oseq
- ocamlPackages.phylogenetics
- ocamlPackages.ppx_irmin
- ocamlPackages.ppx_repr
- ocamlPackages.repr
- ocamlPackages.saturn
- ocamlPackages.tsort
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- soupault

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 67 packages built:

- docfd
- msat
- ocaml-pds
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.cooltt
- ocamlPackages.data-encoding
- ocamlPackages.decoders
- ocamlPackages.decoders-bencode
- ocamlPackages.decoders-cbor
- ocamlPackages.decoders-ezjsonm
- ocamlPackages.decoders-ezxmlm
- ocamlPackages.decoders-jsonaf
- ocamlPackages.decoders-jsonm
- ocamlPackages.decoders-msgpck
- ocamlPackages.decoders-sexplib
- ocamlPackages.decoders-yojson
- ocamlPackages.domainslib
- ocamlPackages.dscheck
- ocamlPackages.either
- ocamlPackages.hashcons
- ocamlPackages.index
- ocamlPackages.irmin
- ocamlPackages.irmin-chunk
- ocamlPackages.irmin-containers
- ocamlPackages.irmin-fs
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.irmin-pack
- ocamlPackages.irmin-test
- ocamlPackages.irmin-tezos
- ocamlPackages.irmin-watcher
- ocamlPackages.jose
- ocamlPackages.lacaml
- ocamlPackages.ladspa
- ocamlPackages.letters
- ocamlPackages.msat
- ocamlPackages.multicore-magic-dscheck
- ocamlformat (ocamlPackages.ocamlformat, ocamlformat_0_28_1)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlformat_0_27_0 (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.oidc
- ocamlPackages.oseq
- ocamlPackages.phylogenetics
- ocamlPackages.ppx_irmin
- ocamlPackages.ppx_repr
- ocamlPackages.repr
- ocamlPackages.saturn
- ocamlPackages.tsort
- ocamlformat_0_20_0
- ocamlformat_0_20_1
- ocamlformat_0_21_0
- ocamlformat_0_22_4
- ocamlformat_0_23_0
- ocamlformat_0_24_1
- ocamlformat_0_25_1
- ocamlformat_0_26_0
- ocamlformat_0_26_1
- ocamlformat_0_26_2
- seppo
- slipshow
- soupault
