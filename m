From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stelliberty: 2.0.25 -> 2.0.36
Date: Tue, 29 Sep 2026 13:13:54 +0000
Message-ID: <568252.c5891036902@nixpkgs.nixlore.dev>
In-Reply-To: <568252@nixpkgs.nixlore.dev>
References: <568252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568252#issuecomment-5891036902
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 568252`
Commit: [`8feb7429d39718adae1bd4c482a8b166b67d8fc5`](https://github.com/NixOS/nixpkgs/commit/8feb7429d39718adae1bd4c482a8b166b67d8fc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8feb7429d39718adae1bd4c482a8b166b67d8fc5..pull/568252/head))
Merge: [`f3a77e275f5f1bdfd2a6706a055fa0c420ea6129`](https://github.com/NixOS/nixpkgs/commit/f3a77e275f5f1bdfd2a6706a055fa0c420ea6129)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/36572433252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6fj73k7634w2mqwcms2j6qmivwbgd7ia-stelliberty-2.0.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/015k36b38lvjzxc59h94qfbjvln68ksk-stelliberty-2.0.35
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- stelliberty

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- stelliberty
