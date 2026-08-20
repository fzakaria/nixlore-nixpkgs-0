From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-rs: modernize
Date: Thu, 20 Aug 2026 04:43:17 +0000
Message-ID: <554584.c5351461818@nixpkgs.nixlore.dev>
In-Reply-To: <554584@nixpkgs.nixlore.dev>
References: <554584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554584#issuecomment-5351461818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554584`
Commit: [`f0d10569ceb3741adb9e4ecf5553ad3558807c8b`](https://github.com/NixOS/nixpkgs/commit/f0d10569ceb3741adb9e4ecf5553ad3558807c8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0d10569ceb3741adb9e4ecf5553ad3558807c8b..pull/554584/head))
Merge: [`836acc83b176cac06e6f42bb13f123712c8a0f6e`](https://github.com/NixOS/nixpkgs/commit/836acc83b176cac06e6f42bb13f123712c8a0f6e)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332457246/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mk4zlgc4a8jncs7hfdc528zbq84pzcdj-protonup-rs-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0m81lw18fgsb4p1ccwcx2yrl274g7lc7-protonup-rs-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- protonup-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- protonup-rs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
