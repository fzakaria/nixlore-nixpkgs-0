From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu-cli: 1.15.0 -> 1.18.1
Date: Mon, 13 Apr 2026 01:46:36 +0000
Message-ID: <509149.c4233282400@nixpkgs.nixlore.dev>
In-Reply-To: <509149@nixpkgs.nixlore.dev>
References: <509149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509149#issuecomment-4233282400
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#509149](https://github.com/NixOS/nixpkgs/pull/509149)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509149`
Commit: [`ac879ed66aded829b58092a0ecffeaa51fa625b8`](https://github.com/NixOS/nixpkgs/commit/ac879ed66aded829b58092a0ecffeaa51fa625b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac879ed66aded829b58092a0ecffeaa51fa625b8..pull/509149/head))
Merge: [`f2148e655315829d1fc28d08c7a868309374483d`](https://github.com/NixOS/nixpkgs/commit/f2148e655315829d1fc28d08c7a868309374483d)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/24321767971

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509149-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5lknj9d2n6ci4ihzzg1fjkqdr2gp58qj-feishu-cli-1.18.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509149-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/bkxmppkiqbvnblbhf1sbmas8ph320nja-feishu-cli-1.18.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509149-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/y3601msqgfh4da8sv5342yrkfrvjg508-feishu-cli-1.18.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishu-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feishu-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- feishu-cli
