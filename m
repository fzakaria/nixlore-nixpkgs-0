From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.markdown: init at 0.2.1
Date: Sun, 14 Dec 2025 17:15:42 +0000
Message-ID: <470167.c3651695418@nixpkgs.nixlore.dev>
In-Reply-To: <470167@nixpkgs.nixlore.dev>
References: <470167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470167#issuecomment-3651695418
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470167`
Commit: [`7c474ba64f0dd8c148693d0b16e4c4402f5d5046`](https://github.com/NixOS/nixpkgs/commit/7c474ba64f0dd8c148693d0b16e4c4402f5d5046) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c474ba64f0dd8c148693d0b16e4c4402f5d5046..pull/470167/head))
Merge: [`ee2c59726ff5e0e6520b44f10a769a89fe594b07`](https://github.com/NixOS/nixpkgs/commit/ee2c59726ff5e0e6520b44f10a769a89fe594b07)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20211267852

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470167-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/27cwjibapkzznh2df30yigd4g3w2xbm6-ocaml5.3.0-markdown-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470167-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wba9s6idfa6v6ymbyq1xw5wh9m981a9b-ocaml5.3.0-markdown-0.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470167-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/z4dv72zzrdzq77wknz3zc2fpl7xp8sj2-ocaml5.3.0-markdown-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470167-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y63h1ccf98pgvflbgqp5m17a38sskira-ocaml5.3.0-markdown-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.markdown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.markdown

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.markdown

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.markdown
