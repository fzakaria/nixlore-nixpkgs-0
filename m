From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] super-productivity: 17.0.2 -> 17.0.12
Date: Mon, 02 Feb 2026 06:10:59 +0000
Message-ID: <486166.c3833123823@nixpkgs.nixlore.dev>
In-Reply-To: <486166@nixpkgs.nixlore.dev>
References: <486166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486166#issuecomment-3833123823
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486166`
Commit: [`4a49773e13cb0913cc07cbc8445a3eca5e36ae58`](https://github.com/NixOS/nixpkgs/commit/4a49773e13cb0913cc07cbc8445a3eca5e36ae58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a49773e13cb0913cc07cbc8445a3eca5e36ae58..pull/486166/head))
Merge: [`57cdb9e1a949acd3478803463c8231481e866e6a`](https://github.com/NixOS/nixpkgs/commit/57cdb9e1a949acd3478803463c8231481e866e6a)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21578993948

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486166-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
