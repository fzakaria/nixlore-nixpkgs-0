From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Fri, 27 Nov 2026 18:32:43 +0000
Message-ID: <576811.c7225599017@nixpkgs.nixlore.dev>
In-Reply-To: <576811@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811#issuecomment-7225599017
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576811`
Commit: [`1f96fa8bdb207c7a0d1938f2b45d226979c4b7d8`](https://github.com/NixOS/nixpkgs/commit/1f96fa8bdb207c7a0d1938f2b45d226979c4b7d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f96fa8bdb207c7a0d1938f2b45d226979c4b7d8..pull/576811/head))
Merge: [`e1a7ef77f27ea49265f722387278c28e28611f78`](https://github.com/NixOS/nixpkgs/commit/e1a7ef77f27ea49265f722387278c28e28611f78)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/46049745069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/qpx31acflmcrgjw05kf722r1hg01qf5k-fcitx5-vinput-2.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/04q24kgd7dq11wx22bk552kw79qibj8j-fcitx5-vinput-2.4.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fcitx5-vinput

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fcitx5-vinput
