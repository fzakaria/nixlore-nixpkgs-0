From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Wed, 22 Jul 2026 23:21:35 +0000
Message-ID: <541797.c5052622958@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5052622958
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541797`
Commit: `a6c9c50eda615e4e06a5b11c19c6aa5f7eb81d0f`

---
### `x86_64-linux`

  :white_check_mark: 119 packages built:

- compcert
- coq (coqPackages.coq, coq_9_1, rocqPackages.coq)
- coq-kernel
- coqPackages.CakeMLExtraction (rocqPackages.CakeMLExtraction)
- coqPackages.CertiRocq (rocqPackages.CertiRocq)
- coqPackages.Cheerios (rocqPackages.Cheerios)
- coqPackages.CoLoR (rocqPackages.CoLoR)
- coqPackages.ConCert (rocqPackages.ConCert)
- coqPackages.ExtLib (rocqPackages.ExtLib)
- coqPackages.ITree (rocqPackages.ITree)
- coqPackages.InfSeqExt (rocqPackages.InfSeqExt)
- coqPackages.MenhirLib (rocqPackages.MenhirLib)
- coqPackages.Ordinal (rocqPackages.Ordinal)
- coqPackages.QuickChick (rocqPackages.QuickChick)
- coqPackages.StructTact (rocqPackages.StructTact)
- coqPackages.TypedExtraction (rocqPackages.TypedExtraction)
- coqPackages.TypedExtraction-common (rocqPackages.TypedExtraction-common)
- coqPackages.TypedExtraction-elm (rocqPackages.TypedExtraction-elm)
- coqPackages.TypedExtraction-plugin (rocqPackages.TypedExtraction-plugin)
- coqPackages.TypedExtraction-rust (rocqPackages.TypedExtraction-rust)
- coqPackages.VST (rocqPackages.VST)
- coqPackages.aac-tactics (rocqPackages.aac-tactics)
- coqPackages.autosubst (rocqPackages.autosubst)
- coqPackages.bignums (rocqPackages.bignums)
- coqPackages.ceres (rocqPackages.ceres)
- coqPackages.ceres-bs (rocqPackages.ceres-bs)
- coqPackages.compcert (rocqPackages.compcert)
- coqPackages.coq-elpi (coqPackages.rocq-elpi, rocqPackages.coq-elpi, rocqPackages.rocq-elpi)
- coqPackages.coq-hammer (rocqPackages.coq-hammer)
- coqPackages.coq-hammer-tactics (rocqPackages.coq-hammer-tactics)
- coqPackages.coq-lsp (rocqPackages.coq-lsp)
- coqPackages.coq-record-update (rocqPackages.coq-record-update)
- coqPackages.coqeal (rocqPackages.coqeal)
- coqPackages.coqprime (rocqPackages.coqprime)
- coqPackages.coquelicot (rocqPackages.coquelicot)
- coqPackages.coqutil (rocqPackages.coqutil)
- coqPackages.deriving (rocqPackages.deriving)
- coqPackages.dpdgraph (rocqPackages.dpdgraph)
- coqPackages.equations (rocqPackages.equations)
- coqPackages.extructures (rocqPackages.extructures)
- coqPackages.fcsl-pcm (rocqPackages.fcsl-pcm)
- coqPackages.flocq (rocqPackages.flocq)
- coqPackages.fourcolor (rocqPackages.fourcolor)
- coqPackages.gaia (rocqPackages.gaia)
- coqPackages.graph-theory (rocqPackages.graph-theory)
- coqPackages.hierarchy-builder (rocqPackages.hierarchy-builder)
- coqPackages.interval (rocqPackages.interval)
- coqPackages.iris (rocqPackages.iris)
- coqPackages.jasmin (rocqPackages.jasmin)
- coqPackages.json (rocqPackages.json)
- coqPackages.libvalidsdp (rocqPackages.libvalidsdp)
- coqPackages.mathcomp (rocqPackages.mathcomp)
- coqPackages.mathcomp-algebra (rocqPackages.mathcomp-algebra)
- coqPackages.mathcomp-algebra-tactics (rocqPackages.mathcomp-algebra-tactics)
- coqPackages.mathcomp-analysis (rocqPackages.mathcomp-analysis)
- coqPackages.mathcomp-analysis-stdlib (rocqPackages.mathcomp-analysis-stdlib)
- coqPackages.mathcomp-bigenough (rocqPackages.mathcomp-bigenough)
- coqPackages.mathcomp-boot (rocqPackages.mathcomp-boot)
- coqPackages.mathcomp-character (coqPackages.mathcomp-group-representation, rocqPackages.mathcomp-character, rocqPackages.mathcomp-group-representation)
- coqPackages.mathcomp-classical (rocqPackages.mathcomp-classical)
- coqPackages.mathcomp-experimental-reals (rocqPackages.mathcomp-experimental-reals)
- coqPackages.mathcomp-field (rocqPackages.mathcomp-field)
- coqPackages.mathcomp-fingroup (coqPackages.mathcomp-finite-group, rocqPackages.mathcomp-fingroup, rocqPackages.mathcomp-finite-group)
- coqPackages.mathcomp-finmap (rocqPackages.mathcomp-finmap)
- coqPackages.mathcomp-infotheo (rocqPackages.mathcomp-infotheo)
- coqPackages.mathcomp-order (rocqPackages.mathcomp-order)
- coqPackages.mathcomp-real-closed (rocqPackages.mathcomp-real-closed)
- coqPackages.mathcomp-reals (rocqPackages.mathcomp-reals)
- coqPackages.mathcomp-reals-stdlib (rocqPackages.mathcomp-reals-stdlib)
- coqPackages.mathcomp-solvable (rocqPackages.mathcomp-solvable)
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect, rocqPackages.mathcomp-ssreflect, rocqPackages.ssreflect)
- coqPackages.mathcomp-tarjan (rocqPackages.mathcomp-tarjan)
- coqPackages.mathcomp-word (rocqPackages.mathcomp-word)
- coqPackages.mathcomp-zify (rocqPackages.mathcomp-zify)
- coqPackages.metarocq (rocqPackages.metarocq)
- coqPackages.metarocq-common (rocqPackages.metarocq-common)
- coqPackages.metarocq-erasure (rocqPackages.metarocq-erasure)
- coqPackages.metarocq-erasure-plugin (rocqPackages.metarocq-erasure-plugin)
- coqPackages.metarocq-pcuic (rocqPackages.metarocq-pcuic)
- coqPackages.metarocq-quotation (rocqPackages.metarocq-quotation)
- coqPackages.metarocq-safechecker (rocqPackages.metarocq-safechecker)
- coqPackages.metarocq-safechecker-plugin (rocqPackages.metarocq-safechecker-plugin)
- coqPackages.metarocq-template-pcuic (rocqPackages.metarocq-template-pcuic)
- coqPackages.metarocq-template-rocq (rocqPackages.metarocq-template-rocq)
- coqPackages.metarocq-translations (rocqPackages.metarocq-translations)
- coqPackages.metarocq-utils (rocqPackages.metarocq-utils)
- coqPackages.micromega-plugin (rocqPackages.micromega-plugin)
- coqPackages.mtac2 (rocqPackages.mtac2)
- coqPackages.multinomials (rocqPackages.multinomials)
- coqPackages.odd-order (rocqPackages.odd-order)
- coqPackages.paco (rocqPackages.paco)
- coqPackages.parsec (rocqPackages.parsec)
- coqPackages.parseque (rocqPackages.parseque)
- coqPackages.reglang (rocqPackages.reglang)
- coqPackages.relation-algebra (rocqPackages.relation-algebra)
- coqPackages.rewriter (rocqPackages.rewriter)
- coqPackages.rocqnavi (rocqPackages.rocqnavi)
- coqPackages.simple-io (rocqPackages.simple-io)
- coqPackages.ssprove (rocqPackages.ssprove)
- coqPackages.stdlib (rocqPackages.stdlib)
- coqPackages.stdpp (rocqPackages.stdpp)
- coqPackages.unicoq (rocqPackages.unicoq)
- coqPackages.validsdp (rocqPackages.validsdp)
- coqPackages.verified-extraction (rocqPackages.verified-extraction)
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- coqPackages.wasmcert (rocqPackages.wasmcert)
- coq_9_0
- coq_9_2
- frama-c
- ivette
- nixpkgs-manual
- ocamlPackages.frama-c
- ocamlPackages.frama-c-lannotate
- ocamlPackages.frama-c-luncov
- ocamlPackages.lambdapi
- ocamlPackages_latest.lambdapi
- satallax
- why3
- why3find
