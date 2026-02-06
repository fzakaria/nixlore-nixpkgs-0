From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobalt: 0.20.2 -> 0.20.3
Date: Fri, 06 Feb 2026 14:53:48 +0000
Message-ID: <487570.c3860900683@nixpkgs.nixlore.dev>
In-Reply-To: <487570@nixpkgs.nixlore.dev>
References: <487570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487570#issuecomment-3860900683
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487570`
Commit: [`4736c05586ef1e8c709f1afffa9329004d22b3a1`](https://github.com/NixOS/nixpkgs/commit/4736c05586ef1e8c709f1afffa9329004d22b3a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4736c05586ef1e8c709f1afffa9329004d22b3a1..pull/487570/head))
Merge: [`b05b737c060aa9b5eabcb2ed4051977d1fce16cd`](https://github.com/NixOS/nixpkgs/commit/b05b737c060aa9b5eabcb2ed4051977d1fce16cd)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/21753991920

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qzcbpvcnk1mp3alrnr6lds4vhmmwmzcl-cobalt-0.20.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pnspbl08n3hp8wr12wb6310j5v24k6z2-cobalt-0.20.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487570-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7sv8d0wqy3higwnbwm8kgb8qapaqh6g1-cobalt-0.20.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487570-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/09mm850jd529pa452xn0a3y8my9yxaqc-cobalt-0.20.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cobalt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cobalt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cobalt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cobalt
