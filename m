From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.1.2 -> 2.1.3
Date: Wed, 13 May 2026 14:31:52 +0000
Message-ID: <519780.c4442063939@nixpkgs.nixlore.dev>
In-Reply-To: <519780@nixpkgs.nixlore.dev>
References: <519780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519780#issuecomment-4442063939
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519780`
Commit: [`63b92d6853d85a973a34927bc16eda8ae9d471b9`](https://github.com/NixOS/nixpkgs/commit/63b92d6853d85a973a34927bc16eda8ae9d471b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63b92d6853d85a973a34927bc16eda8ae9d471b9..pull/519780/head))
Merge: [`dacee46ecae0c9ba9e56ff53b1d5c24e85eb0bd9`](https://github.com/NixOS/nixpkgs/commit/dacee46ecae0c9ba9e56ff53b1d5c24e85eb0bd9)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25805380214

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519780-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yva153pvwj7k7wzsa76g0zf8yr026f2w-fscan-2.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519780-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/jxy79c2ckvx7rw4v94ly0n8mybl4qdbv-fscan-2.1.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519780-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gnbycia71rw5761fch8gwsv5vcpc3p9r-fscan-2.1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519780-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5r07x4ydy87rc46ypn3zhk6g7f4kxc87-fscan-2.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fscan
