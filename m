From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: force swing look&feel
Date: Sat, 19 Sep 2026 10:11:13 +0000
Message-ID: <564864.c5740958206@nixpkgs.nixlore.dev>
In-Reply-To: <564864@nixpkgs.nixlore.dev>
References: <564864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564864#issuecomment-5740958206
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 564864`
Commit: [`a055eebe54c7ab2119c971360f8145ac54a1c707`](https://github.com/NixOS/nixpkgs/commit/a055eebe54c7ab2119c971360f8145ac54a1c707) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a055eebe54c7ab2119c971360f8145ac54a1c707..pull/564864/head))
Merge: [`00420f5fc62d0aa356282a43e274ac9f2acfd095`](https://github.com/NixOS/nixpkgs/commit/00420f5fc62d0aa356282a43e274ac9f2acfd095)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/35436514206/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5ay3nk0nmhs1cbbnflm8x7r8sfafw4is-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/81q6srjjhnh8b39vhsqm0f5d6nj51bkm-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/r7671w9wynv15kfsib9g9wj5i8k1dcdk-ninjabrain-bot-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ninjabrain-bot
