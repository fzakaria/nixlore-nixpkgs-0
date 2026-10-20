From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jupynvim: 0.4.5 -> 0.4.6
Date: Tue, 20 Oct 2026 22:41:26 +0000
Message-ID: <576577.c6303396677@nixpkgs.nixlore.dev>
In-Reply-To: <576577@nixpkgs.nixlore.dev>
References: <576577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576577#issuecomment-6303396677
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576577`
Commit: [`4d7789848e2adda76ba43f8813b4d67000d92e25`](https://github.com/NixOS/nixpkgs/commit/4d7789848e2adda76ba43f8813b4d67000d92e25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d7789848e2adda76ba43f8813b4d67000d92e25..pull/576577/head))
Merge: [`36dfff27e2947f5f2e6930c2ba299968d5b59e6e`](https://github.com/NixOS/nixpkgs/commit/36dfff27e2947f5f2e6930c2ba299968d5b59e6e)

Triggered by @nyxar77 (153492661)
Logs: https://github.com/nyxar77/nixpkgs-review-gha/actions/runs/39508954710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/43c9nr49b4bb7h1yas2mn9w1089xv56a-vimplugin-jupynvim-0.4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/jglgv2j5w0ijb21q51rxsf8j7ahn26py-vimplugin-jupynvim-0.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nyxar77-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nyxar77-nixpkgs-review.cachix.org-1:eJ8hKPIuHQYspFwnkczjwlnrF8qSDTR1619Jc5Q6yKI=
  ' \
  /nix/store/840gmhanxza5i1n49gfya3gr86hqgyvr-vimplugin-jupynvim-0.4.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- vimPlugins.jupynvim

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- vimPlugins.jupynvim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- vimPlugins.jupynvim
