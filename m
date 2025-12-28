From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] yarn2nix-moretea: update dependencies for yarn2nix
Date: Sun, 28 Dec 2025 23:02:07 +0000
Message-ID: <474898.c3695118096@nixpkgs.nixlore.dev>
In-Reply-To: <474898@nixpkgs.nixlore.dev>
References: <474898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474898#issuecomment-3695118096
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474898`
Commit: [`0a15e878eb7859a6068922c2b76aa292a48cef50`](https://github.com/NixOS/nixpkgs/commit/0a15e878eb7859a6068922c2b76aa292a48cef50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a15e878eb7859a6068922c2b76aa292a48cef50..pull/474898/head))
Merge: [`2c8c24e9b7db51c191552afc6cfee81a9b28fb5b`](https://github.com/NixOS/nixpkgs/commit/2c8c24e9b7db51c191552afc6cfee81a9b28fb5b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20560682222

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474898-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s3w9ihf1s12y6mzclbipa70i0vk29fn3-yarn2nix-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474898-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2rxbx26cyj74zba42kjn69hqh5xpsb3m-yarn2nix-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474898-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z7h3w21as8ibxqfk63rkhl0zszc8rqyx-yarn2nix-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474898-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1rjmzja5rmilbic1lr1vw5cc7yryfyg5-yarn2nix-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix
