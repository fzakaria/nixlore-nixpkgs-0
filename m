From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zashboard: init at 3.4.0
Date: Tue, 14 Apr 2026 03:20:56 +0000
Message-ID: <480306.c4241103107@nixpkgs.nixlore.dev>
In-Reply-To: <480306@nixpkgs.nixlore.dev>
References: <480306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480306#issuecomment-4241103107
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#480306](https://github.com/NixOS/nixpkgs/pull/480306)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480306`
Commit: [`b698b0234a37bf8b9d352189d50320ab83927a12`](https://github.com/NixOS/nixpkgs/commit/b698b0234a37bf8b9d352189d50320ab83927a12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b698b0234a37bf8b9d352189d50320ab83927a12..pull/480306/head))
Merge: [`34ff9a9feb364997599791537a05cec57ab40e63`](https://github.com/NixOS/nixpkgs/commit/34ff9a9feb364997599791537a05cec57ab40e63)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/24379004366

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480306-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/srfv10c5a0szyirsrqnmqhq9r4q68vc8-zashboard-3.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480306-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/azhkj4plj5jvcx3n273i65zmddf1xiij-zashboard-3.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480306-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/cdzvd56fpzxvyxypqk88n3n3mc283xlx-zashboard-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zashboard

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zashboard

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zashboard
