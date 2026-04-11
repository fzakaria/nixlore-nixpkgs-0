From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rimsort: 1.0.73 -> 1.0.76, add update script
Date: Sat, 11 Apr 2026 11:59:49 +0000
Message-ID: <508946.c4229381431@nixpkgs.nixlore.dev>
In-Reply-To: <508946@nixpkgs.nixlore.dev>
References: <508946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508946#issuecomment-4229381431
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508946`
Commit: [`0570bc976739a495a3270eb8b84fe55fea80bf47`](https://github.com/NixOS/nixpkgs/commit/0570bc976739a495a3270eb8b84fe55fea80bf47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0570bc976739a495a3270eb8b84fe55fea80bf47..pull/508946/head))
Merge: [`0c8f46391a0f6cd12b322150cd1ebc73ede4ed59`](https://github.com/NixOS/nixpkgs/commit/0c8f46391a0f6cd12b322150cd1ebc73ede4ed59)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/24281949013

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508946-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/i9v8l4dvrjqlk9xn6znzn5k9xkplbh6v-rimsort-1.0.76
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
