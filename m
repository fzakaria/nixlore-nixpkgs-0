From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: 3.9.1.89198 -> 3.9.2.89815
Date: Sun, 29 Nov 2026 05:39:36 +0000
Message-ID: <594889.c7251383965@nixpkgs.nixlore.dev>
In-Reply-To: <594889@nixpkgs.nixlore.dev>
References: <594889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594889#issuecomment-7251383965
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594889`
Commit: [`1e0da780a1eb340b73a08a2e8094ec8f113c431c`](https://github.com/NixOS/nixpkgs/commit/1e0da780a1eb340b73a08a2e8094ec8f113c431c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e0da780a1eb340b73a08a2e8094ec8f113c431c..pull/594889/head))
Merge: [`cf9a87d7a184357c94e4cdf1baef5311acbd2b51`](https://github.com/NixOS/nixpkgs/commit/cf9a87d7a184357c94e4cdf1baef5311acbd2b51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229765271/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qdqr0i72nk34yrg5dn2w30yfdmvd93gr-jetbrains-toolbox-3.9.2.89815
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3xa0wkazfc4y5ybxpbjqg1w5xi8y2rv-jetbrains-toolbox-3.9.2.89815
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52yiqj04wwcymfzrnxg68japqbcjf8ck-jetbrains-toolbox-3.9.2.89815
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jetbrains-toolbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jetbrains-toolbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jetbrains-toolbox
