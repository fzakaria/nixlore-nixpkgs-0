From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.20.1 -> 18.21.2
Date: Fri, 04 Sep 2026 02:55:20 +0000
Message-ID: <559439.c5535001087@nixpkgs.nixlore.dev>
In-Reply-To: <559439@nixpkgs.nixlore.dev>
References: <559439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559439#issuecomment-5535001087
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 559439`
Commit: [`1d4cecc76917ab5984b5c7dd5fe26a33ef752749`](https://github.com/NixOS/nixpkgs/commit/1d4cecc76917ab5984b5c7dd5fe26a33ef752749) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d4cecc76917ab5984b5c7dd5fe26a33ef752749..pull/559439/head))
Merge: [`bee700d2a8cfcc63344ece9cb34783776b34adf6`](https://github.com/NixOS/nixpkgs/commit/bee700d2a8cfcc63344ece9cb34783776b34adf6)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/33829551358/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/fw5hnm0d41vqkhdhn8q7fq2b03ja6cbw-super-productivity-18.21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/64qf5slhf3ym9a4byv5nxy7kzh1jga5h-super-productivity-18.21.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/zsgqqa9v484qc9hrnp0gr3nf7azvmhi5-super-productivity-18.21.2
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- super-productivity
