From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-lang: init at 0.3.1
Date: Sun, 15 Feb 2026 00:37:40 +0000
Message-ID: <484620.c3902884052@nixpkgs.nixlore.dev>
In-Reply-To: <484620@nixpkgs.nixlore.dev>
References: <484620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484620#issuecomment-3902884052
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484620`
Commit: [`df02d2b9c246fa41bc683d352341efd589318a95`](https://github.com/NixOS/nixpkgs/commit/df02d2b9c246fa41bc683d352341efd589318a95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df02d2b9c246fa41bc683d352341efd589318a95..pull/484620/head))
Merge: [`8723fe348fd48f526621fde48cc84c6d4917ffe2`](https://github.com/NixOS/nixpkgs/commit/8723fe348fd48f526621fde48cc84c6d4917ffe2)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22026824343

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484620-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2fq449lcrs6g9zvdjdg4rfj4viam15w1-t-lang-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484620-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/l6nz9qwjnznjn84drd5f73w8l696as1y-t-lang-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484620-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7jj2j8l3qm3i4j6irlkzxy3scizz3j6l-t-lang-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484620-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/v28ihiigvaaa1sl08556zfl6yizaciwg-t-lang-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- t-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- t-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- t-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- t-lang
