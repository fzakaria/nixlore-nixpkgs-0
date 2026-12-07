From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: 2.4.2 -> 2.5.0
Date: Mon, 07 Dec 2026 04:33:18 +0000
Message-ID: <598593.c7471862903@nixpkgs.nixlore.dev>
In-Reply-To: <598593@nixpkgs.nixlore.dev>
References: <598593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598593#issuecomment-7471862903
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 598593`
Commit: [`cb129261329769252f157c1d83baa81d4c24c5a5`](https://github.com/NixOS/nixpkgs/commit/cb129261329769252f157c1d83baa81d4c24c5a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb129261329769252f157c1d83baa81d4c24c5a5..pull/598593/head))
Merge: [`650e7173d9fc95fff9049f340ed84d2720fc5a20`](https://github.com/NixOS/nixpkgs/commit/650e7173d9fc95fff9049f340ed84d2720fc5a20)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/47748385015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/86rzpdyca8k0z8rmrk8r9fmw74mwswac-fcitx5-vinput-lite-2.5.0 \
  /nix/store/4wawa9aaf3ylkrclxl4vrcq42yba7q24-fcitx5-vinput-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/spg71nxa1g9si0mfad74p94y2g320w19-fcitx5-vinput-lite-2.5.0 \
  /nix/store/sp5lmbmjxabhfpbyxlxza6i9i8d0q5ca-fcitx5-vinput-2.5.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- fcitx5-vinput-lite
- fcitx5-vinput
