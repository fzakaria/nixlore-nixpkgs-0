From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Fri, 24 Apr 2026 16:00:13 +0000
Message-ID: <511999.c4314524641@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#issuecomment-4314524641
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511999](https://github.com/NixOS/nixpkgs/pull/511999)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511999`
Commit: [`c264444f6f1af3aec5324de4c207f5b692085bea`](https://github.com/NixOS/nixpkgs/commit/c264444f6f1af3aec5324de4c207f5b692085bea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c264444f6f1af3aec5324de4c207f5b692085bea..pull/511999/head))
Merge: [`6206a6af3b79aa2f16216b8a938417e1319e824d`](https://github.com/NixOS/nixpkgs/commit/6206a6af3b79aa2f16216b8a938417e1319e824d)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/24896659996

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/k6dqxpwbfyx2wncqzfzc8dj657pra0an-aube-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5g918123yaiipj4glj0s4diq1wbacz2i-aube-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/g5c280xqjz6xc9hx1vr123p3izd2s9ls-aube-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aube
