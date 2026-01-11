From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmrfrs: init at 0.8.8
Date: Sun, 11 Jan 2026 08:22:48 +0000
Message-ID: <478952.c3734227154@nixpkgs.nixlore.dev>
In-Reply-To: <478952@nixpkgs.nixlore.dev>
References: <478952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478952#issuecomment-3734227154
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478952`
Commit: [`49665277564335f8df4f34e3bc67e12401e18a88`](https://github.com/NixOS/nixpkgs/commit/49665277564335f8df4f34e3bc67e12401e18a88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49665277564335f8df4f34e3bc67e12401e18a88..pull/478952/head))
Merge: [`0d8461f8edc2ddc9e96912155268a39a92d91c5b`](https://github.com/NixOS/nixpkgs/commit/0d8461f8edc2ddc9e96912155268a39a92d91c5b)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20892032056

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478952-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/57pwbdid0ap13wrmilhmqa42y33knfcw-rmrfrs-0.8.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-478952-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4n4ic0x2vjx5nys42l3amfw8gbzzmyjc-rmrfrs-0.8.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-478952-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/df6b71bphxzzlccq7ymsrmg7d3jzrfhx-rmrfrs-0.8.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rmrfrs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rmrfrs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rmrfrs

---
### `x86-64-darwin` (sandbox = relaxed)
(Installing nixpkgs-review fails. Skipped.)
