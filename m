From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass-mac: 6.11.20.2229 -> 6.12.7.2787
Date: Sun, 01 Nov 2026 11:11:50 +0000
Message-ID: <581708.c6557154774@nixpkgs.nixlore.dev>
In-Reply-To: <581708@nixpkgs.nixlore.dev>
References: <581708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581708#issuecomment-6557154774
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 581708`
Commit: [`f2b01ca79071563ee43d3c9d1e138ebba0ea1765`](https://github.com/NixOS/nixpkgs/commit/f2b01ca79071563ee43d3c9d1e138ebba0ea1765) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2b01ca79071563ee43d3c9d1e138ebba0ea1765..pull/581708/head))
Merge: [`a47d56fe8ebd8f3f7152e89da07fe3670c7fa4c5`](https://github.com/NixOS/nixpkgs/commit/a47d56fe8ebd8f3f7152e89da07fe3670c7fa4c5)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/41300369992/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/v7cdvkpi5aacmvvywhk8m5ay2cfkhqfm-enpass-mac-6.12.7.2787
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- enpass-mac
