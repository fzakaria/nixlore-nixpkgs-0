From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sat, 18 Apr 2026 16:33:26 +0000
Message-ID: <511079.c4274113962@nixpkgs.nixlore.dev>
In-Reply-To: <511079@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#issuecomment-4274113962
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511079`
Commit: [`c777df3223138b6ed5dcac17a5758f33aa547038`](https://github.com/NixOS/nixpkgs/commit/c777df3223138b6ed5dcac17a5758f33aa547038) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c777df3223138b6ed5dcac17a5758f33aa547038..pull/511079/head))
Merge: [`672b472f6998c251fbb95adffcdd178fa4544544`](https://github.com/NixOS/nixpkgs/commit/672b472f6998c251fbb95adffcdd178fa4544544)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24608886053

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511079-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/87sqa13fm5q8hi904whi90b57mj89h3p-easylpac-0.8.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511079-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/0cgqcx1qrhl7a43qaqq4q869s9k5mrm6-easylpac-0.8.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- easylpac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- easylpac

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
