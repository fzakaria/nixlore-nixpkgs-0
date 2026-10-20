From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-alloydb-auth-proxy: 1.17.0 -> 1.17.1
Date: Tue, 20 Oct 2026 04:19:58 +0000
Message-ID: <574948.c6283292923@nixpkgs.nixlore.dev>
In-Reply-To: <574948@nixpkgs.nixlore.dev>
References: <574948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574948#issuecomment-6283292923
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574948`
Commit: [`0de1f81023247863290cfe23d9f27f96d76b6194`](https://github.com/NixOS/nixpkgs/commit/0de1f81023247863290cfe23d9f27f96d76b6194) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0de1f81023247863290cfe23d9f27f96d76b6194..pull/574948/head))
Merge: [`d23e2bb02f1fbdfe22770d83c3ec80afc7e45bc7`](https://github.com/NixOS/nixpkgs/commit/d23e2bb02f1fbdfe22770d83c3ec80afc7e45bc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39367447214/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85cwav0199j0j8km4d7j0p6q9yfwhxw8-google-alloydb-auth-proxy-1.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryhd75mlqagq3rc9iwdw5vsdw6bapkwv-google-alloydb-auth-proxy-1.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1ai4saqxcgvdgapazspjwa150wgvfyb-google-alloydb-auth-proxy-1.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- google-alloydb-auth-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- google-alloydb-auth-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- google-alloydb-auth-proxy
