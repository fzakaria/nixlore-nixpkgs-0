From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.rpclib:_9.0.0_=E2=86=92_10.2.0?=
Date: Thu, 28 May 2026 14:10:49 +0000
Message-ID: <525108.c4564868989@nixpkgs.nixlore.dev>
In-Reply-To: <525108@nixpkgs.nixlore.dev>
References: <525108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525108#issuecomment-4564868989
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525108`
Commit: [`f6045c00022bb1b651e1a524f1250a67f0d53fa6`](https://github.com/NixOS/nixpkgs/commit/f6045c00022bb1b651e1a524f1250a67f0d53fa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6045c00022bb1b651e1a524f1250a67f0d53fa6..pull/525108/head))
Merge: [`8a285e7658855d988046f974367b0bf2fa9f6142`](https://github.com/NixOS/nixpkgs/commit/8a285e7658855d988046f974367b0bf2fa9f6142)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26579622015

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525108-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/skbwyfhmbnri1j86230jlp21np47ry2g-ocaml5.4.1-ppx_deriving_rpc-10.2.0 \
  /nix/store/rvivz7wfic1flwb16bhmbqnv0ysvgv8g-ocaml5.4.1-rpclib-10.2.0 \
  /nix/store/mzwza2wv82qlpl7hxhbvdsw0fpaznr1k-ocaml5.4.1-rpclib-lwt-10.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.ppx_deriving_rpc (ocamlPackages_latest.ppx_deriving_rpc)
- ocamlPackages.rpclib (ocamlPackages_latest.rpclib)
- ocamlPackages.rpclib-lwt (ocamlPackages_latest.rpclib-lwt)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.ppx_deriving_rpc (ocamlPackages_latest.ppx_deriving_rpc)
- ocamlPackages.rpclib (ocamlPackages_latest.rpclib)
- ocamlPackages.rpclib-lwt (ocamlPackages_latest.rpclib-lwt)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ocamlPackages.ppx_deriving_rpc (ocamlPackages_latest.ppx_deriving_rpc)
- ocamlPackages.rpclib (ocamlPackages_latest.rpclib)
- ocamlPackages.rpclib-lwt (ocamlPackages_latest.rpclib-lwt)
