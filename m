From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.{mirage-bootvar-unix,mirage-device,samplerate,semaphore-compat,trie}: small cleaning
Date: Sat, 29 Nov 2025 22:24:11 +0000
Message-ID: <465834.c3591988151@nixpkgs.nixlore.dev>
In-Reply-To: <465834@nixpkgs.nixlore.dev>
References: <465834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465834#issuecomment-3591988151
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465834`
Commit: `d66b9b57a07e56adde7ebf9b398fbf7f1fea09c8`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- libbap
- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_6_17.drbd
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd
- linuxKernel.packages.linux_xanmod_stable.drbd
- linuxKernel.packages.linux_zen.drbd
- ocamlPackages.bap
- ocamlPackages.janeStreet.ppx_python
- ocamlPackages.pyml

  :white_check_mark: 64 packages built:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_xanmod.drbd
- liquidsoap
- nixpkgs-manual
- ocamlPackages.arp
- ocamlPackages.conduit-mirage
- ocamlPackages.dns-certify
- ocamlPackages.dns-cli
- ocamlPackages.dns-client-mirage
- ocamlPackages.dns-mirage
- ocamlPackages.dns-resolver
- ocamlPackages.dns-server
- ocamlPackages.dns-stub
- ocamlPackages.ethernet
- ocamlPackages.git-mirage
- ocamlPackages.git-paf
- ocamlPackages.git-unix
- ocamlPackages.gluten-mirage
- ocamlPackages.happy-eyeballs-mirage
- ocamlPackages.http-mirage-client
- ocamlPackages.index
- ocamlPackages.irmin-git
- ocamlPackages.irmin-graphql
- ocamlPackages.irmin-mirage-git
- ocamlPackages.irmin-mirage-graphql
- ocamlPackages.irmin-pack
- ocamlPackages.irmin-tezos
- ocamlPackages.lambda-term
- ocamlPackages.letsencrypt-mirage
- ocamlPackages.mew
- ocamlPackages.mew_vi
- ocamlPackages.mimic-happy-eyeballs
- ocamlPackages.mirage-bootvar-unix
- ocamlPackages.mirage-device
- ocamlPackages.mirage-nat
- ocamlPackages.mirage-net
- ocamlPackages.mirage-net-xen
- ocamlPackages.mirage-protocols
- ocamlPackages.mirage-vnetif
- ocamlPackages.netchannel
- ocamlPackages.ocp-browser
- ocamlPackages.paf
- ocamlPackages.paf-cohttp
- ocamlPackages.plotkicadsch
- ocamlPackages.rtop
- ocamlPackages.samplerate
- ocamlPackages.semaphore-compat
- ocamlPackages.tcpip
- ocamlPackages.trie
- ocamlPackages.utop
- python312Packages.bap
- python312Packages.bap.dist
- python313Packages.bap
- python313Packages.bap.dist
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches
