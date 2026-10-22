From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-server: 3.10.1 -> 3.11.0
Date: Thu, 22 Oct 2026 17:12:52 +0000
Message-ID: <563548.c6346695448@nixpkgs.nixlore.dev>
In-Reply-To: <563548@nixpkgs.nixlore.dev>
References: <563548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563548#issuecomment-6346695448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563548`
Commit: [`1875155d388a47bb9f3977be5b6792f7f8e02132`](https://github.com/NixOS/nixpkgs/commit/1875155d388a47bb9f3977be5b6792f7f8e02132) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1875155d388a47bb9f3977be5b6792f7f8e02132..pull/563548/head))
Merge: [`31fe5fd5b4bcdae24752848ed066a8e41d8da593`](https://github.com/NixOS/nixpkgs/commit/31fe5fd5b4bcdae24752848ed066a8e41d8da593)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39813829876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4c1j7vb47yr34sk0yymqfrrwy469rx62-zwave-js-server-3.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60s26gjigf5i0xykq8x1283zndhxmviv-zwave-js-server-3.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68b4wkw7xp9k5gadzm8mcbsqdbsps9ik-zwave-js-server-3.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zwave-js-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zwave-js-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zwave-js-server
