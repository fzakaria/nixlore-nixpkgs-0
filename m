From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsonpath: 0.9.1-unstable-2024-11-15 -> 0.10.0
Date: Mon, 27 Apr 2026 11:42:18 +0000
Message-ID: <513979.c4326664199@nixpkgs.nixlore.dev>
In-Reply-To: <513979@nixpkgs.nixlore.dev>
References: <513979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513979#issuecomment-4326664199
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513979`
Commit: [`106e92d0ff13f7b36adc8045083a1b346eef59cb`](https://github.com/NixOS/nixpkgs/commit/106e92d0ff13f7b36adc8045083a1b346eef59cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/106e92d0ff13f7b36adc8045083a1b346eef59cb..pull/513979/head))
Merge: [`cc865413208f3ee8f27897824ceda8d542d259e0`](https://github.com/NixOS/nixpkgs/commit/cc865413208f3ee8f27897824ceda8d542d259e0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24992353180

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513979-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qr5c358b15d5j2igmamlklaaxmvi3fsr-rsonpath-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513979-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v3amzkvqyv7z4jpxicrg1zq6k4cnb3k9-rsonpath-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513979-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gaznk9nbw2236khbcnl7lk92v8fcdi44-rsonpath-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513979-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bdqgmlfxszb1cad9dakabzql8dr8nz8x-rsonpath-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rsonpath

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rsonpath

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsonpath

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rsonpath
