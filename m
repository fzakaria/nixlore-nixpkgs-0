From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.eio:_1.4_=E2=86=92_1.5?=
Date: Sun, 23 Aug 2026 21:49:44 +0000
Message-ID: <554329.c5388651358@nixpkgs.nixlore.dev>
In-Reply-To: <554329@nixpkgs.nixlore.dev>
References: <554329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554329#issuecomment-5388651358
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## ❌ `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))
> 
> Command: `nixpkgs-review pr 554329` Commit: [`327872209ae1652ba4b4878efcfa9215360c7039`](https://github.com/NixOS/nixpkgs/commit/327872209ae1652ba4b4878efcfa9215360c7039) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/327872209ae1652ba4b4878efcfa9215360c7039..pull/554329/head)) Merge: [`bd6b00395dcebcc5dddb5e97d93b9645eb40d93c`](https://github.com/NixOS/nixpkgs/commit/bd6b00395dcebcc5dddb5e97d93b9645eb40d93c)
> 
> Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32662165024/attempts/1
> 
> ### `x86_64-linux`
> ✅ 39 packages built:
> * docfd
> * nixtamal
> * ocamlPackages.caqti-eio
> * ocamlPackages.cohttp-eio
> * ocamlPackages.eio
> * ocamlPackages.eio-ssl
> * ocamlPackages.eio_linux
> * ocamlPackages.eio_main
> * ocamlPackages.eio_posix
> * ocamlPackages.gluten-eio
> * ocamlPackages.h2-eio
> * ocamlPackages.httpun-eio
> * ocamlPackages.linol-eio
> * ocamlPackages.lwt_eio
> * ocamlPackages.multipart_form-eio
> * ocamlPackages.pgx_eio
> * ocamlPackages.piaf
> * ocamlPackages.tar-eio
> * ocamlPackages.tls-eio
> * ocamlPackages.wayland
> * ocamlPackages_latest.caqti-eio
> * ocamlPackages_latest.cohttp-eio
> * ocamlPackages_latest.eio
> * ocamlPackages_latest.eio-ssl
> * ocamlPackages_latest.eio_linux
> * ocamlPackages_latest.eio_main
> * ocamlPackages_latest.eio_posix
> * ocamlPackages_latest.gluten-eio
> * ocamlPackages_latest.h2-eio
> * ocamlPackages_latest.httpun-eio
> * ocamlPackages_latest.linol-eio
> * ocamlPackages_latest.lwt_eio
> * ocamlPackages_latest.multipart_form-eio
> * ocamlPackages_latest.pgx_eio
> * ocamlPackages_latest.piaf
> * ocamlPackages_latest.tar-eio
> * ocamlPackages_latest.tls-eio
> * ocamlPackages_latest.wayland
> * wayland-proxy-virtwl
> 
> ### `aarch64-linux`
> ✅ 39 packages built:
> * docfd
> * nixtamal
> * ocamlPackages.caqti-eio
> * ocamlPackages.cohttp-eio
> * ocamlPackages.eio
> * ocamlPackages.eio-ssl
> * ocamlPackages.eio_linux
> * ocamlPackages.eio_main
> * ocamlPackages.eio_posix
> * ocamlPackages.gluten-eio
> * ocamlPackages.h2-eio
> * ocamlPackages.httpun-eio
> * ocamlPackages.linol-eio
> * ocamlPackages.lwt_eio
> * ocamlPackages.multipart_form-eio
> * ocamlPackages.pgx_eio
> * ocamlPackages.piaf
> * ocamlPackages.tar-eio
> * ocamlPackages.tls-eio
> * ocamlPackages.wayland
> * ocamlPackages_latest.caqti-eio
> * ocamlPackages_latest.cohttp-eio
> * ocamlPackages_latest.eio
> * ocamlPackages_latest.eio-ssl
> * ocamlPackages_latest.eio_linux
> * ocamlPackages_latest.eio_main
> * ocamlPackages_latest.eio_posix
> * ocamlPackages_latest.gluten-eio
> * ocamlPackages_latest.h2-eio
> * ocamlPackages_latest.httpun-eio
> * ocamlPackages_latest.linol-eio
> * ocamlPackages_latest.lwt_eio
> * ocamlPackages_latest.multipart_form-eio
> * ocamlPackages_latest.pgx_eio
> * ocamlPackages_latest.piaf
> * ocamlPackages_latest.tar-eio
> * ocamlPackages_latest.tls-eio
> * ocamlPackages_latest.wayland
> * wayland-proxy-virtwl
> 
> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> * ocamlPackages_latest.cohttp-eio
> * ocamlPackages_latest.tls-eio
> 
> ✅ 34 packages built:

@SuperSandro2000 your bot seems to have committed changes that broke a few packages!

EDIT: Ah I see now that you added it to merge queue, did you miss the build failures?
