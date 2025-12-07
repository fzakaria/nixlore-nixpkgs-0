From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdown-oxide: 0.25.8 -> 0.25.10
Date: Sun, 07 Dec 2025 22:16:50 +0000
Message-ID: <457884.c3623581996@nixpkgs.nixlore.dev>
In-Reply-To: <457884@nixpkgs.nixlore.dev>
References: <457884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457884#issuecomment-3623581996
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457884`
Commit: [`0ea5dd1524f47080723dac036e2eba372233bf93`](https://github.com/NixOS/nixpkgs/commit/0ea5dd1524f47080723dac036e2eba372233bf93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ea5dd1524f47080723dac036e2eba372233bf93..pull/457884/head))
Merge: [`78112f2835eaae79a55864d400218622837e2f62`](https://github.com/NixOS/nixpkgs/commit/78112f2835eaae79a55864d400218622837e2f62)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20010991161

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/7f99wvq1i6ybl7y5xhi5q1wp8v36vrng-markdown-oxide-0.25.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/g4y11kkbrdhc8yr2pabzxmv8ymynj6ch-markdown-oxide-0.25.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/hkxqjd8g6rh8zdpm3qfsif01kgnaik7z-markdown-oxide-0.25.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/x4phk0nsb59hrng8qysml4dsxqc3kvjd-markdown-oxide-0.25.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- markdown-oxide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- markdown-oxide

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- markdown-oxide

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- markdown-oxide
