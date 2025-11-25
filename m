From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 16.3.0 -> 16.3.6
Date: Tue, 25 Nov 2025 18:36:38 +0000
Message-ID: <464101.c3577026731@nixpkgs.nixlore.dev>
In-Reply-To: <464101@nixpkgs.nixlore.dev>
References: <464101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464101#issuecomment-3577026731
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464101`
Commit: [`5d170770a122f5d416837dde962044ebee5a7f34`](https://github.com/NixOS/nixpkgs/commit/5d170770a122f5d416837dde962044ebee5a7f34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d170770a122f5d416837dde962044ebee5a7f34..pull/464101/head))
Merge: [`69058f21a6324268614c2f12794ccf5acac7e40d`](https://github.com/NixOS/nixpkgs/commit/69058f21a6324268614c2f12794ccf5acac7e40d)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/19678893139

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464101-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/dskc7k25jg1a2k5fc9b7ha66kzcaw8c0-super-productivity-16.3.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464101-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/jh5hk62ksdsvqhqxkgrjd5vr08ffc2s9-super-productivity-16.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- super-productivity
