From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.8.0 -> 1.9.1
Date: Sat, 09 May 2026 12:40:33 +0000
Message-ID: <518270.c4412542638@nixpkgs.nixlore.dev>
In-Reply-To: <518270@nixpkgs.nixlore.dev>
References: <518270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518270#issuecomment-4412542638
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#518270](https://github.com/NixOS/nixpkgs/pull/518270)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518270`
Commit: [`ace7cbee2f5d624aefd7d42ee479764f80dc4927`](https://github.com/NixOS/nixpkgs/commit/ace7cbee2f5d624aefd7d42ee479764f80dc4927) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ace7cbee2f5d624aefd7d42ee479764f80dc4927..pull/518270/head))
Merge: [`04f271a58b910da4805525dce6c508cec17c412a`](https://github.com/NixOS/nixpkgs/commit/04f271a58b910da4805525dce6c508cec17c412a)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/25599965069

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/pscrzajdy3dnzrhffxg5nca5pcy7shpr-aube-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518270-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/zdysmx3hpcr7gzjc78pn1pv2dfxg3hny-aube-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518270-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/v0ylh9sfmm66vpg705vmg78ki24kh28b-aube-1.9.1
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
