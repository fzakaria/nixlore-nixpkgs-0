From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zonetimeline-tui: Init at 0.4.1
Date: Sat, 10 Oct 2026 13:52:19 +0000
Message-ID: <572493.c6098189280@nixpkgs.nixlore.dev>
In-Reply-To: <572493@nixpkgs.nixlore.dev>
References: <572493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572493#issuecomment-6098189280
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6329a68`](https://github.com/Defelo/nixpkgs-review-gha/commit/6329a68ddf674cb91eb7025970c78a36d6b10399))

Command: `nixpkgs-review pr 572493`
Commit: [`a8c2148cefc3bdc3b9b68f303fcee983f2ee219f`](https://github.com/NixOS/nixpkgs/commit/a8c2148cefc3bdc3b9b68f303fcee983f2ee219f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8c2148cefc3bdc3b9b68f303fcee983f2ee219f..pull/572493/head))
Merge: [`5c905f23a73cda8f62926b518a0a6a2508378600`](https://github.com/NixOS/nixpkgs/commit/5c905f23a73cda8f62926b518a0a6a2508378600)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/38056812205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/wb72nw5913j7nj7lcls6lf493wbxg2q0-zonetimeline-tui-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/s8f4qzhkrfq9dirkmrk1584r9yhcgm95-zonetimeline-tui-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/9hr6grs7ssnd8ksmv8j9s7k94jamjjdb-zonetimeline-tui-0.4.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zonetimeline-tui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zonetimeline-tui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zonetimeline-tui
