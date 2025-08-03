From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fmt: 0.10.0 -> 0.11.0
Date: Sun, 03 Aug 2025 21:36:59 +0000
Message-ID: <429250.c3148714185@nixpkgs.nixlore.dev>
In-Reply-To: <429250@nixpkgs.nixlore.dev>
References: <429250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429250#issuecomment-3148714185
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429250`
Commit: `4fcfcfd1428690dd80e768034f4a78ddec21516b`

---
### `x86_64-linux`

  :fast_forward: 15 packages marked as broken and skipped:

- comby
- libbap
- linuxKernel.packages.linux_5_4_hardened.drbd
- ocamlPackages.bonsai
- ocamlPackages.chacha
- ocamlPackages.codicons
- ocamlPackages.domainslib
- ocamlPackages.incr_dom
- ocamlPackages.minttea
- ocamlPackages.opium
- ocamlPackages.ppx_css
- ocamlPackages.riot
- ocamlPackages.torch
- ocamlPackages.virtual_dom
- ocamlPackages.virtual_dom_toplayer

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_6_15.drbd
- linuxKernel.packages.linux_6_16.drbd
- linuxKernel.packages.linux_latest_libre.drbd
- linuxKernel.packages.linux_libre.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_stable.drbd)
- linuxKernel.packages.linux_zen.drbd

  :white_check_mark: 824 packages built:

- acgtk
- advi
- alt-ergo
- alt-ergo.bin
- beluga
- caper
- cerberus
- cmdstan
- coccinelle
- coqPackages.ElmExtraction
- coqPackages.QuickChick
- coqPackages.RustExtraction
- coqPackages.autosubst
- coqPackages.coq-elpi (rocqPackages.rocq-elpi)
- coqPackages.coq-lsp
- coqPackages.coqeal
- coqPackages.coquelicot
- coqPackages.deriving
- coqPackages.equations
- coqPackages.extructures
- coqPackages.fcsl-pcm
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.graph-theory
- coqPackages.hierarchy-builder (rocqPackages.hierarchy-builder)
- coqPackages.interval
- coqPackages.jasmin
- coqPackages.mathcomp
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-analysis-stdlib
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-boot
- coqPackages.mathcomp-character
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-experimental-reals
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-order
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-reals
- coqPackages.mathcomp-reals-stdlib
- coqPackages.mathcomp-solvable
- coqPackages.mathcomp-ssreflect
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metacoq
- coqPackages.metacoq-common
- coqPackages.metacoq-erasure
- coqPackages.metacoq-erasure-plugin
- coqPackages.metacoq-pcuic
- coqPackages.metacoq-quotation
- coqPackages.metacoq-safechecker
- coqPackages.metacoq-safechecker-plugin
- coqPackages.metacoq-template-coq
- coqPackages.metacoq-template-pcuic
- coqPackages.metacoq-translations
- coqPackages.metacoq-utils
- coqPackages.metarocq
- coqPackages.metarocq-common
- coqPackages.metarocq-erasure
- coqPackages.metarocq-erasure-plugin
- coqPackages.metarocq-pcuic
- coqPackages.metarocq-quotation
- coqPackages.metarocq-safechecker
- coqPackages.metarocq-safechecker-plugin
- coqPackages.metarocq-template-pcuic
- coqPackages.metarocq-template-rocq
- coqPackages.metarocq-translations
- coqPackages.metarocq-utils
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.reglang
- coqPackages.ssprove
- coqPackages.vscoq-language-server
- cvehound
- cvehound.dist
- docfd
- dune-release
- easycrypt
- eff
- flow
- framac
- fstar
- glsurf
- gnat12Packages.gnatprove
- gnat13Packages.gnatprove
- gnat14Packages.gnatprove
- google-drive-ocamlfuse
- gradescope-submit
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hol_light
- jackline
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- ledit
- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_10_hardened.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_5_15_hardened.drbd
- linuxKernel.packages.linux_5_4.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_1_hardened.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_6_6_hardened.drbd
- linuxKernel.packages.linux_xanmod.drbd
- liquidsoap
- merge-fmt
- msat
- ocamlPackages.abstract_algebra
- ocamlPackages.accessor
- ocamlPackages.accessor_async
- ocamlPackages.accessor_base
- ocamlPackages.accessor_core
- ocamlPackages.alcotest
- ocamlPackages.alcotest-lwt
- ocamlPackages.alcotest-mirage
- ocamlPackages.algaeff
- ocamlPackages.amqp-client-async
- ocamlPackages.amqp-client-lwt
- ocamlPackages.angstrom
- ocamlPackages.angstrom-async
- ocamlPackages.angstrom-lwt-unix
- ocamlPackages.angstrom-unix
- ocamlPackages.arp
- ocamlPackages.asai
- ocamlPackages.asn1-combinators
- ocamlPackages.async
- ocamlPackages.async_durable
- ocamlPackages.async_extra
- ocamlPackages.async_find
- ocamlPackages.async_inotify
- ocamlPackages.async_interactive
- ocamlPackages.async_js
- ocamlPackages.async_kernel
- ocamlPackages.async_log
- ocamlPackages.async_rpc_kernel
- ocamlPackages.async_rpc_websocket
- ocamlPackages.async_sendfile
- ocamlPackages.async_shell
- ocamlPackages.async_smtp
- ocamlPackages.async_ssl
- ocamlPackages.async_unix
- ocamlPackages.async_websocket
- ocamlPackages.atdgen
- ocamlPackages.awa
- ocamlPackages.awa-mirage
- ocamlPackages.babel
- ocamlPackages.backoff
- ocamlPackages.base
- ocamlPackages.base64
- ocamlPackages.base_bigstring
- ocamlPackages.base_quickcheck
- ocamlPackages.base_trie
- ocamlPackages.bigarray-overlap
- ocamlPackages.bignum
- ocamlPackages.bigstringaf
- ocamlPackages.bin_prot
- ocamlPackages.biotk
- ocamlPackages.bisect_ppx
- ocamlPackages.bistro
- ocamlPackages.bls12-381
- ocamlPackages.bls12-381-signature
- ocamlPackages.bos
- ocamlPackages.brr
- ocamlPackages.bytestring
- ocamlPackages.ca-certs
- ocamlPackages.ca-certs-nss
- ocamlPackages.callipyge
- ocamlPackages.camlimages
- ocamlPackages.camlp5
- ocamlPackages.capitalization
- ocamlPackages.capnp
- ocamlPackages.caqti
- ocamlPackages.caqti-async
- ocamlPackages.caqti-driver-mariadb
- ocamlPackages.caqti-driver-postgresql
- ocamlPackages.caqti-driver-sqlite3
- ocamlPackages.caqti-dynload
- ocamlPackages.caqti-eio
- ocamlPackages.caqti-lwt
- ocamlPackages.caqti-type-calendar
- ocamlPackages.carton
- ocamlPackages.carton-git
- ocamlPackages.carton-lwt
- ocamlPackages.cfstream
- ocamlPackages.checkseum
- ocamlPackages.class_group_vdf
- ocamlPackages.cohttp
- ocamlPackages.cohttp-async
- ocamlPackages.cohttp-lwt
- ocamlPackages.cohttp-lwt-jsoo
- ocamlPackages.cohttp-lwt-unix
- ocamlPackages.cohttp-top
- ocamlPackages.cohttp_async_websocket
- ocamlPackages.cohttp_static_handler
- ocamlPackages.colors
- ocamlPackages.conduit
- ocamlPackages.conduit-async
- ocamlPackages.conduit-lwt
- ocamlPackages.conduit-lwt-unix
- ocamlPackages.conduit-mirage
- ocamlPackages.config
- ocamlPackages.containers
- ocamlPackages.containers-data
- ocamlPackages.content_security_policy
- ocamlPackages.cooltt
- ocamlPackages.core
- ocamlPackages.core_bench
- ocamlPackages.core_extended
- ocamlPackages.core_kernel
- ocamlPackages.core_unix
- ocamlPackages.cow
- ocamlPackages.cstruct
- ocamlPackages.cstruct-async
- ocamlPackages.cstruct-lwt
- ocamlPackages.cstruct-sexp
- ocamlPackages.cstruct-unix
- ocamlPackages.csvfields
- ocamlPackages.curly
- ocamlPackages.dap
- ocamlPackages.data-encoding
- ocamlPackages.dates_calc
- ocamlPackages.dbf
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
- ocamlPackages.decompress
- ocamlPackages.dedent
- ocamlPackages.delimited_parsing
- ocamlPackages.digestif
- ocamlPackages.dispatch
- ocamlPackages.dns
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client
- ocamlPackages.dns-client-lwt
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.dns-tsig
- ocamlPackages.dnssec
- ocamlPackages.dolmen
- ocamlPackages.dolmen_loop
- ocamlPackages.dolmen_lsp
- ocamlPackages.dolmen_type
- ocamlPackages.domain-local-await
- ocamlPackages.domain-local-timeout
- ocamlPackages.domain-name
- ocamlPackages.dose3
- ocamlPackages.dream
- ocamlPackages.dream-html
- ocamlPackages.dream-httpaf
- ocamlPackages.dream-pure
- ocamlPackages.dscheck
- ocamlPackages.duff
- ocamlPackages.dune-action-plugin
- ocamlPackages.dune-build-info
- ocamlPackages.dune-rpc
- ocamlPackages.duration
- ocamlPackages.earlybird
- ocamlPackages.ecaml
- ocamlPackages.eio
- ocamlPackages.eio-ssl
- ocamlPackages.eio_linux
- ocamlPackages.eio_main
- ocamlPackages.eio_posix
- ocamlPackages.elpi
- ocamlPackages.email_message
- ocamlPackages.emile
- ocamlPackages.encore
- ocamlPackages.env_config
- ocamlPackages.eqaf-cstruct
- ocamlPackages.ethernet
- ocamlPackages.expect_test_helpers_async
- ocamlPackages.expect_test_helpers_core
- ocamlPackages.ezjsonm
- ocamlPackages.ezjsonm-encoding
- ocamlPackages.faraday
- ocamlPackages.faraday-async
- ocamlPackages.faraday-lwt
- ocamlPackages.faraday-lwt-unix
- ocamlPackages.farfadet
- ocamlPackages.ff
- ocamlPackages.ff-pbt
- ocamlPackages.fieldslib
- ocamlPackages.file_path
- ocamlPackages.flex
- ocamlPackages.fmt
- ocamlPackages.functoria
- ocamlPackages.fuzzy_match
- ocamlPackages.fzf
- ocamlPackages.gapi-ocaml
- ocamlPackages.gel
- ocamlPackages.gen_js_api
- ocamlPackages.genspio
- ocamlPackages.get-activity
- ocamlPackages.get-activity-lib
- ocamlPackages.git
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.github
- ocamlPackages.github-data
- ocamlPackages.github-jsoo
- ocamlPackages.github-unix
- ocamlPackages.gitlab
- ocamlPackages.gitlab-jsoo
- ocamlPackages.gitlab-unix
- ocamlPackages.gluon
- ocamlPackages.gluten
- ocamlPackages.gluten-async
- ocamlPackages.gluten-eio
- ocamlPackages.gluten-lwt
- ocamlPackages.gluten-lwt-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.gmap
- ocamlPackages.graphql
- ocamlPackages.graphql-cohttp
- ocamlPackages.graphql-lwt
- ocamlPackages.graphql_parser
- ocamlPackages.graphql_ppx
- ocamlPackages.h1
- ocamlPackages.h2
- ocamlPackages.h2-eio
- ocamlPackages.h2-lwt
- ocamlPackages.h2-lwt-unix
- ocamlPackages.hack_parallel
- ocamlPackages.hacl-star
- ocamlPackages.happy-eyeballs
- ocamlPackages.happy-eyeballs-lwt
- ocamlPackages.happy-eyeballs-mirage
- ocamlPackages.hex
- ocamlPackages.hex_encode
- ocamlPackages.higher_kinded
- ocamlPackages.higlo
- ocamlPackages.hkdf
- ocamlPackages.hpack
- ocamlPackages.http-mirage-client
- ocamlPackages.httpaf
- ocamlPackages.httpaf-lwt-unix
- ocamlPackages.httpun
- ocamlPackages.httpun-eio
- ocamlPackages.httpun-lwt
- ocamlPackages.httpun-lwt-unix
- ocamlPackages.httpun-types
- ocamlPackages.httpun-ws
- ocamlPackages.httpun-ws-lwt
- ocamlPackages.imagelib
- ocamlPackages.incr_map
- ocamlPackages.incr_select
- ocamlPackages.incremental
- ocamlPackages.indentation_buffer
- ocamlPackages.index
- ocamlPackages.int_repr
- ocamlPackages.integers_stubs_js
- ocamlPackages.io-page
- ocamlPackages.ipaddr
- ocamlPackages.ipaddr-cstruct
- ocamlPackages.ipaddr-sexp
- ocamlPackages.iri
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
- ocamlPackages.iter
- ocamlPackages.jane_rope
- ocamlPackages.janestreet_cpuid
- ocamlPackages.janestreet_csv
- ocamlPackages.jingoo
- ocamlPackages.jose
- ocamlPackages.js_of_ocaml
- ocamlPackages.js_of_ocaml-compiler
- ocamlPackages.js_of_ocaml-lwt
- ocamlPackages.js_of_ocaml-ppx
- ocamlPackages.js_of_ocaml-ppx_deriving_json
- ocamlPackages.js_of_ocaml-toplevel
- ocamlPackages.js_of_ocaml-tyxml
- ocamlPackages.js_of_ocaml_patches
- ocamlPackages.json-data-encoding
- ocamlPackages.json-data-encoding-bson
- ocamlPackages.jsonaf
- ocamlPackages.jsont
- ocamlPackages.jst-config
- ocamlPackages.junit_alcotest
- ocamlPackages.jwto
- ocamlPackages.kcas
- ocamlPackages.kdf
- ocamlPackages.kdl
- ocamlPackages.ke
- ocamlPackages.kqueue
- ocamlPackages.lambda-term
- ocamlPackages.lambdapi
- ocamlPackages.landmarks-ppx
- ocamlPackages.legacy_diffable
- ocamlPackages.lens
- ocamlPackages.letsencrypt
- ocamlPackages.letsencrypt-app
- ocamlPackages.letsencrypt-dns
- ocamlPackages.letsencrypt-mirage
- ocamlPackages.libc
- ocamlPackages.linol
- ocamlPackages.linol-eio
- ocamlPackages.linol-lwt
- ocamlPackages.logs
- ocamlPackages.lru
- ocamlPackages.lru_cache
- ocamlPackages.lsp
- ocamlPackages.lustre-v6
- ocamlPackages.luv
- ocamlPackages.lwt_eio
- ocamlPackages.lwt_ppx
- ocamlPackages.lwt_ssl
- ocamlPackages.macaddr
- ocamlPackages.macaddr-cstruct
- ocamlPackages.macaddr-sexp
- ocamlPackages.magic-trace
- ocamlPackages.man_in_the_middle_debugger
- ocamlPackages.mdx
- ocamlPackages.mdx.bin
- ocamlPackages.mdx.lib
- ocamlPackages.mec
- ocamlPackages.melange
- ocamlPackages.melange-json
- ocamlPackages.melange-json-native
- ocamlPackages.metrics
- ocamlPackages.metrics-influx
- ocamlPackages.metrics-lwt
- ocamlPackages.metrics-rusage
- ocamlPackages.metrics-unix
- ocamlPackages.middleware
- ocamlPackages.mimic
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage
- ocamlPackages.mirage-block
- ocamlPackages.mirage-block-combinators
- ocamlPackages.mirage-block-ramdisk
- ocamlPackages.mirage-block-unix
- ocamlPackages.mirage-bootvar-xen
- ocamlPackages.mirage-console
- ocamlPackages.mirage-crypto
- ocamlPackages.mirage-crypto-ec
- ocamlPackages.mirage-crypto-pk
- ocamlPackages.mirage-crypto-rng
- ocamlPackages.mirage-crypto-rng-miou-unix
- ocamlPackages.mirage-crypto-rng-mirage
- ocamlPackages.mirage-device
- ocamlPackages.mirage-flow
- ocamlPackages.mirage-flow-combinators
- ocamlPackages.mirage-flow-unix
- ocamlPackages.mirage-kv
- ocamlPackages.mirage-logs
- ocamlPackages.mirage-nat
- ocamlPackages.mirage-net
- ocamlPackages.mirage-net-xen
- ocamlPackages.mirage-profile
- ocamlPackages.mirage-protocols
- ocamlPackages.mirage-random
- ocamlPackages.mirage-random-test
- ocamlPackages.mirage-runtime
- ocamlPackages.mirage-sleep
- ocamlPackages.mirage-time-unix
- ocamlPackages.mirage-unix
- ocamlPackages.mirage-vnetif
- ocamlPackages.mirage-xen
- ocamlPackages.mirage.dev
- ocamlPackages.mldoc
- ocamlPackages.mlx
- ocamlPackages.morbig
- ocamlPackages.mrmime
- ocamlPackages.msat
- ocamlPackages.msgpck
- ocamlPackages.multicore-bench
- ocamlPackages.multicore-magic
- ocamlPackages.multipart-form-data
- ocamlPackages.multipart_form
- ocamlPackages.multipart_form-lwt
- ocamlPackages.mustache
- ocamlPackages.n_ary
- ocamlPackages.netchannel
- ocamlPackages.nice_parser
- ocamlPackages.note
- ocamlPackages.numeric_string
- ocamlPackages.ocaml-embed-file
- ocamlPackages.ocaml-lsp
- ocamlPackages.ocaml-monadic
- ocamlPackages.ocaml-print-intf
- ocamlPackages.ocaml-protoc-plugin
- ocamlPackages.ocaml-r
- ocamlPackages.ocaml-version
- ocamlPackages.ocaml_openapi_generator
- ocamlPackages.ocamlformat (ocamlPackages.ocamlformat_0_27_0)
- ocamlPackages.ocamlformat-lib
- ocamlPackages.ocamlformat-mlx
- ocamlPackages.ocamlformat-mlx-lib
- ocamlPackages.ocamlmerlin-mlx
- ocamlPackages.ocf_ppx
- ocamlPackages.ocplib-simplex
- ocamlPackages.ocsigen-ppx-rpc
- ocamlPackages.ocsigen_server
- ocamlPackages.ocsipersist
- ocamlPackages.ocsipersist-lib
- ocamlPackages.ocsipersist-pgsql
- ocamlPackages.ocsipersist-sqlite
- ocamlPackages.ocurl
- ocamlPackages.odig
- ocamlPackages.odoc
- ocamlPackages.of_json
- ocamlPackages.ohex
- ocamlPackages.oidc
- ocamlPackages.ojs
- ocamlPackages.ordinal_abbreviation
- ocamlPackages.oseq
- ocamlPackages.otfed
- ocamlPackages.otr
- ocamlPackages.owl
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.parsexp
- ocamlPackages.patdiff
- ocamlPackages.patience_diff
- ocamlPackages.patricia-tree
- ocamlPackages.pbkdf
- ocamlPackages.pcap-format
- ocamlPackages.pecu
- ocamlPackages.pgocaml
- ocamlPackages.pgocaml_ppx
- ocamlPackages.phylogenetics
- ocamlPackages.piaf
- ocamlPackages.plotkicadsch
- ocamlPackages.poll
- ocamlPackages.polling_state_rpc
- ocamlPackages.posixat
- ocamlPackages.pp
- ocamlPackages.ppx_accessor
- ocamlPackages.ppx_assert
- ocamlPackages.ppx_bap
- ocamlPackages.ppx_base
- ocamlPackages.ppx_bench
- ocamlPackages.ppx_bin_prot
- ocamlPackages.ppx_bitstring
- ocamlPackages.ppx_blob
- ocamlPackages.ppx_cold
- ocamlPackages.ppx_compare
- ocamlPackages.ppx_conv_func
- ocamlPackages.ppx_cstruct
- ocamlPackages.ppx_csv_conv
- ocamlPackages.ppx_custom_printf
- ocamlPackages.ppx_demo
- ocamlPackages.ppx_derive_at_runtime
- ocamlPackages.ppx_deriving
- ocamlPackages.ppx_deriving_cmdliner
- ocamlPackages.ppx_deriving_protobuf
- ocamlPackages.ppx_deriving_qcheck
- ocamlPackages.ppx_deriving_rpc
- ocamlPackages.ppx_deriving_yaml
- ocamlPackages.ppx_deriving_yojson
- ocamlPackages.ppx_diff
- ocamlPackages.ppx_disable_unused_warnings
- ocamlPackages.ppx_embed_file
- ocamlPackages.ppx_enumerate
- ocamlPackages.ppx_expect
- ocamlPackages.ppx_fields_conv
- ocamlPackages.ppx_fixed_literal
- ocamlPackages.ppx_gen_rec
- ocamlPackages.ppx_globalize
- ocamlPackages.ppx_hash
- ocamlPackages.ppx_here
- ocamlPackages.ppx_ignore_instrumentation
- ocamlPackages.ppx_import
- ocamlPackages.ppx_inline_test
- ocamlPackages.ppx_irmin
- ocamlPackages.ppx_jane
- ocamlPackages.ppx_js_style
- ocamlPackages.ppx_jsonaf_conv
- ocamlPackages.ppx_let
- ocamlPackages.ppx_log
- ocamlPackages.ppx_lun
- ocamlPackages.ppx_module_timer
- ocamlPackages.ppx_monad
- ocamlPackages.ppx_optcomp
- ocamlPackages.ppx_optional
- ocamlPackages.ppx_pattern_bind
- ocamlPackages.ppx_pipebang
- ocamlPackages.ppx_quick_test
- ocamlPackages.ppx_repr
- ocamlPackages.ppx_sexp_conv
- ocamlPackages.ppx_sexp_message
- ocamlPackages.ppx_sexp_value
- ocamlPackages.ppx_stable
- ocamlPackages.ppx_stable_witness
- ocamlPackages.ppx_string
- ocamlPackages.ppx_string_conv
- ocamlPackages.ppx_tydi
- ocamlPackages.ppx_typed_fields
- ocamlPackages.ppx_typerep_conv
- ocamlPackages.ppx_variants_conv
- ocamlPackages.ppx_yojson_conv
- ocamlPackages.ppxlib
- ocamlPackages.ppxlib_jane
- ocamlPackages.pratter
- ocamlPackages.prettym
- ocamlPackages.printbox
- ocamlPackages.printbox-text
- ocamlPackages.profunctor
- ocamlPackages.progress
- ocamlPackages.prometheus
- ocamlPackages.promise_jsoo
- ocamlPackages.protocol_version_header
- ocamlPackages.psq
- ocamlPackages.pure-html
- ocamlPackages.qcheck-alcotest
- ocamlPackages.re2
- ocamlPackages.re2_stable
- ocamlPackages.reason
- ocamlPackages.reason-native.cli
- ocamlPackages.reason-native.console
- ocamlPackages.reason-native.dir
- ocamlPackages.reason-native.file-context-printer
- ocamlPackages.reason-native.fp
- ocamlPackages.reason-native.frame
- ocamlPackages.reason-native.fs
- ocamlPackages.reason-native.pastel
- ocamlPackages.reason-native.pastel-console
- ocamlPackages.reason-native.qcheck-rely
- ocamlPackages.reason-native.refmterr
- ocamlPackages.reason-native.rely
- ocamlPackages.reason-native.rely-junit-reporter
- ocamlPackages.reason-native.unicode
- ocamlPackages.reason-native.unicode-config
- ocamlPackages.reason-native.utf8
- ocamlPackages.reason-react
- ocamlPackages.reason-react-ppx
- ocamlPackages.rebez
- ocamlPackages.record_builder
- ocamlPackages.redis-async
- ocamlPackages.regex_parser_intf
- ocamlPackages.reperf
- ocamlPackages.repr
- ocamlPackages.resource_cache
- ocamlPackages.resto
- ocamlPackages.resto-acl
- ocamlPackages.resto-cohttp
- ocamlPackages.resto-cohttp-client
- ocamlPackages.resto-cohttp-self-serving-client
- ocamlPackages.resto-cohttp-server
- ocamlPackages.resto-directory
- ocamlPackages.resto-json
- ocamlPackages.rio
- ocamlPackages.rock
- ocamlPackages.rosetta
- ocamlPackages.rpclib
- ocamlPackages.rpclib-lwt
- ocamlPackages.rtop
- ocamlPackages.sail
- ocamlPackages.saturn
- ocamlPackages.saturn_lockfree
- ocamlPackages.scfg
- ocamlPackages.secp256k1
- ocamlPackages.secp256k1-internal
- ocamlPackages.sedlex
- ocamlPackages.sel
- ocamlPackages.semantic_version
- ocamlPackages.semver
- ocamlPackages.seqes
- ocamlPackages.sexp
- ocamlPackages.sexp_diff
- ocamlPackages.sexp_grammar
- ocamlPackages.sexp_macro
- ocamlPackages.sexp_pretty
- ocamlPackages.sexp_select
- ocamlPackages.sexplib
- ocamlPackages.shared-memory-ring
- ocamlPackages.shared-memory-ring-lwt
- ocamlPackages.shell
- ocamlPackages.shexp
- ocamlPackages.slug
- ocamlPackages.smtml
- ocamlPackages.spawn
- ocamlPackages.spices
- ocamlPackages.splay_tree
- ocamlPackages.splittable_random
- ocamlPackages.ssl
- ocamlPackages.stdio
- ocamlPackages.stog
- ocamlPackages.stog_asy
- ocamlPackages.stog_markdown
- ocamlPackages.stored_reversed
- ocamlPackages.streamable
- ocamlPackages.tar
- ocamlPackages.tar-eio
- ocamlPackages.tar-unix
- ocamlPackages.tcpip
- ocamlPackages.tdigest
- ocamlPackages.telegraml
- ocamlPackages.terminal
- ocamlPackages.terminal_size
- ocamlPackages.textutils
- ocamlPackages.textutils_kernel
- ocamlPackages.tezos-base58
- ocamlPackages.tezt
- ocamlPackages.thread-table
- ocamlPackages.tilde_f
- ocamlPackages.time_now
- ocamlPackages.timedesc
- ocamlPackages.timezone
- ocamlPackages.tls
- ocamlPackages.tls-async
- ocamlPackages.tls-eio
- ocamlPackages.tls-lwt
- ocamlPackages.tls-mirage
- ocamlPackages.topological_sort
- ocamlPackages.tsort
- ocamlPackages.tuntap
- ocamlPackages.type_eq
- ocamlPackages.type_id
- ocamlPackages.typerep
- ocamlPackages.tyre
- ocamlPackages.tyxml-lwd
- ocamlPackages.uecc
- ocamlPackages.unstrctrd
- ocamlPackages.uopt
- ocamlPackages.uri
- ocamlPackages.uri-sexp
- ocamlPackages.uring
- ocamlPackages.username_kernel
- ocamlPackages.utop
- ocamlPackages.uuuu
- ocamlPackages.variantslib
- ocamlPackages.vcaml
- ocamlPackages.vchan
- ocamlPackages.vdom
- ocamlPackages.versioned_polling_state_rpc
- ocamlPackages.vg
- ocamlPackages.visitors
- ocamlPackages.wasm
- ocamlPackages.wasm_of_ocaml-compiler
- ocamlPackages.wayland
- ocamlPackages.webbrowser
- ocamlPackages.webmachine
- ocamlPackages.x509
- ocamlPackages.xtmpl
- ocamlPackages.xtmpl_ppx
- ocamlPackages.xxhash
- ocamlPackages.yaml
- ocamlPackages.yaml-sexp
- ocamlPackages.yuscii
- ocamlPackages.yuujinchou
- ocamlPackages.zarith_stubs_js
- ocamlPackages.zstandard
- ocamlformat_0_19_0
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
- ocsigen-i18n
- opam-publish
- orpie
- owi
- prooftree
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.cmdstanpy
- python312Packages.cmdstanpy.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.cmdstanpy
- python313Packages.cmdstanpy.dist
- python313Packages.prophet
- python313Packages.prophet.dist
- sail-riscv
- satyrographos
- satysfi
- seppo
- slipshow
- soupault
- spatial-shell
- stanc
- wayland-proxy-virtwl
- why3
- why3.dev
- wyrd

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_15.drbd
<pre>make -C /nix/store/61jym287qj4r036hijvccz5pg5fnimx5-linux-6.15.9-dev/lib/modules/6.15.9/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.15.9/drbd_buildtag.c
  COPY    build-6.15.9/Kbuild
  GEN     build-6.15.9/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.15.9/compat.patch
  COPY    build-6.15.9/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.15.9
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.9
  CHK     build-6.15.9/compat.patch
  LN      build-6.15.9/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.9/compat.patch ./build-6.15.9/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.9/compat.patch
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: build-6.15.9/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.9/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/61jym287qj4r036hijvccz5pg5fnimx5-linux-6.15.9-dev/lib/modules/6.15.9/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/61jym287qj4r036hijvccz5pg5fnimx5-linux-6.15.9-dev/lib/modules/6.15.9/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_6_16.drbd
<pre>make -C /nix/store/c3m0i4hcqglfxw9c5axjjijrj1brqylx-linux-6.16-dev/lib/modules/6.16.0/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.16.0/drbd_buildtag.c
  COPY    build-6.16.0/Kbuild
  GEN     build-6.16.0/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.16.0/compat.patch
  COPY    build-6.16.0/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.16.0
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.16.0
  CHK     build-6.16.0/compat.patch
  LN      build-6.16.0/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.16.0/compat.patch ./build-6.16.0/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.16.0/compat.patch
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: build-6.16.0/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.16.0/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/c3m0i4hcqglfxw9c5axjjijrj1brqylx-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/c3m0i4hcqglfxw9c5axjjijrj1brqylx-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_lqx.drbd
<pre>make -C /nix/store/8yw3mcb8gkzd9l8f8izqhgrf7agnbk35-linux-lqx-6.15.8-dev/lib/modules/6.15.8-lqx1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  COPY    build-6.15.8-lqx1/Kbuild
  GEN     build-6.15.8-lqx1/drbd_buildtag.c
  GEN     build-6.15.8-lqx1/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.15.8-lqx1/compat.patch
  COPY    build-6.15.8-lqx1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.15.8-lqx1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.8-lqx1
  CHK     build-6.15.8-lqx1/compat.patch
  LN      build-6.15.8-lqx1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.8-lqx1/compat.patch ./build-6.15.8-lqx1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.8-lqx1/compat.patch
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: build-6.15.8-lqx1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.8-lqx1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/8yw3mcb8gkzd9l8f8izqhgrf7agnbk35-linux-lqx-6.15.8-dev/lib/modules/6.15.8-lqx1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/8yw3mcb8gkzd9l8f8izqhgrf7agnbk35-linux-lqx-6.15.8-dev/lib/modules/6.15.8-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.drbd
<pre>make -C /nix/store/dww1qy95zil63q1jwkjg1xbbbkpglpyj-linux-xanmod-6.15.9-dev/lib/modules/6.15.9-xanmod1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.15.9-xanmod1/drbd_buildtag.c
  COPY    build-6.15.9-xanmod1/Kbuild
  GEN     build-6.15.9-xanmod1/.kernel.config.gz
  COPY    build-6.15.9-xanmod1/drbd-kernel-compat/handshake/Kbuild
make -C ./. -f Makefile.spatch build-6.15.9-xanmod1/compat.patch
  GENPATCHNAMES   6.15.9-xanmod1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.9-xanmod1
  CHK     build-6.15.9-xanmod1/compat.patch
  LN      build-6.15.9-xanmod1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.9-xanmod1/compat.patch ./build-6.15.9-xanmod1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.9-xanmod1/compat.patch
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: build-6.15.9-xanmod1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.9-xanmod1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/dww1qy95zil63q1jwkjg1xbbbkpglpyj-linux-xanmod-6.15.9-dev/lib/modules/6.15.9-xanmod1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/dww1qy95zil63q1jwkjg1xbbbkpglpyj-linux-xanmod-6.15.9-dev/lib/modules/6.15.9-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_zen.drbd
<pre>make -C /nix/store/9d8wirnrha0cg9ls5aby691gvs4jga2c-linux-zen-6.15.8-dev/lib/modules/6.15.8-zen1/build    "PRE_CFLAGS=" M=/build/drbd-9.2.12/drbd obj-m=dummy-for-prep.o dummy-for-patch.o
  GEN     build-6.15.8-zen1/drbd_buildtag.c
  COPY    build-6.15.8-zen1/Kbuild
  GEN     build-6.15.8-zen1/.kernel.config.gz
make -C ./. -f Makefile.spatch build-6.15.8-zen1/compat.patch
  COPY    build-6.15.8-zen1/drbd-kernel-compat/handshake/Kbuild
  GENPATCHNAMES   6.15.8-zen1
	SPATCH	 e5d7ecc00b4c36c8bca44e6526417dcf  6.15.8-zen1
  CHK     build-6.15.8-zen1/compat.patch
  LN      build-6.15.8-zen1/compat.patch -> ../drbd-kernel-compat/cocci_cache/e5d7ecc00b4c36c8bca44e6526417dcf/compat.patch
set -- ./build-6.15.8-zen1/compat.patch ./build-6.15.8-zen1/compat.h;	\
test $1 -nt $2 || touch -r $1 $2
  SPLIT   build-6.15.8-zen1/compat.patch
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash: line 1: build-6.15.8-zen1/compat.patch: No such file or directory
make[4]: *** [Kbuild:222: build-6.15.8-zen1/.ts.compat.patch] Error 1
make[3]: *** [/nix/store/9d8wirnrha0cg9ls5aby691gvs4jga2c-linux-zen-6.15.8-dev/lib/modules/6.15.8-zen1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/9d8wirnrha0cg9ls5aby691gvs4jga2c-linux-zen-6.15.8-dev/lib/modules/6.15.8-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:244: prep] Error 2
make[1]: Leaving directory '/build/drbd-9.2.12/drbd'
make: *** [Makefile:131: module] Error 2</pre>
