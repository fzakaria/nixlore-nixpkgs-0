From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sun, 17 Aug 2025 17:57:14 +0000
Message-ID: <434081.c3194554032@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3194554032
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434081`
Commit: [`56fd5b95de95099ba8b5a5745f36887f5f714bae`](https://github.com/NixOS/nixpkgs/commit/56fd5b95de95099ba8b5a5745f36887f5f714bae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56fd5b95de95099ba8b5a5745f36887f5f714bae..pull/434081/head))
Merge: [`681aaf18b32cc7853a1d0670d1a7f5df68156ffa`](https://github.com/NixOS/nixpkgs/commit/681aaf18b32cc7853a1d0670d1a7f5df68156ffa)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17023986493

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434081-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vsywlwp8z8hhl5i5dfgbaszvrfx3z949-radicle-tui-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434081-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gan9xzhk2ivpychdbrri1jfpqwwfvsrq-radicle-tui-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434081-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddq10ipr53pjsyj6lhz3r7yyq071dxnx-radicle-tui-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-tui
