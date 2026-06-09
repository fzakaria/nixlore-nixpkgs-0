From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 09 Jun 2026 23:10:06 +0000
Message-ID: <527809.c4664920114@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4664920114
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#527809](https://github.com/NixOS/nixpkgs/pull/527809)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b1028cc`](https://github.com/Defelo/nixpkgs-review-gha/commit/b1028cc2819c714b6d2cb2809f3568bd00813d00))

Command: `nixpkgs-review pr 527809`
Commit: [`437b054c0808a887aac27997f8c1f472cc988e5a`](https://github.com/NixOS/nixpkgs/commit/437b054c0808a887aac27997f8c1f472cc988e5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/437b054c0808a887aac27997f8c1f472cc988e5a..pull/527809/head))
Merge: [`eb3cefc9fd1bacfee4d669ddbeb3ce25755d113c`](https://github.com/NixOS/nixpkgs/commit/eb3cefc9fd1bacfee4d669ddbeb3ce25755d113c)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/27183755387

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/q26d0p37wxn6sshadcrdk1kvlfnfv000-super-productivity-18.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/j7zc32cp6y38dpknll6d5m0zn3198vj3-super-productivity-18.9.1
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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- super-productivity
