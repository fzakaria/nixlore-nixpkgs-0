From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-redacted-script: use installFonts
Date: Sat, 06 Jun 2026 21:41:24 +0000
Message-ID: <528953.c4640441393@nixpkgs.nixlore.dev>
In-Reply-To: <528953@nixpkgs.nixlore.dev>
References: <528953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528953#issuecomment-4640441393
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528953`
Commit: [`987ccf87ae05ed7b4e4641435c809d7009417a28`](https://github.com/NixOS/nixpkgs/commit/987ccf87ae05ed7b4e4641435c809d7009417a28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/987ccf87ae05ed7b4e4641435c809d7009417a28..pull/528953/head))
Merge: [`14950783ffab5977bd1ca7cb614fd735daa41895`](https://github.com/NixOS/nixpkgs/commit/14950783ffab5977bd1ca7cb614fd735daa41895)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27074525546

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528953-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mz6jsd26jqcv3gsrh2c29z546vv2vc9q-elementary-redacted-script-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528953-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gpvyyir19yzl3akxicyd854589gzqrbc-elementary-redacted-script-5.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528953-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w2ji132zdi2mjidx6y5bnfj9z2lxpb4a-elementary-redacted-script-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528953-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/q3q8wmigrnfwwmhj0n56y7vjp5rmbixh-elementary-redacted-script-5.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pantheon.elementary-redacted-script

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pantheon.elementary-redacted-script

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pantheon.elementary-redacted-script

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pantheon.elementary-redacted-script
