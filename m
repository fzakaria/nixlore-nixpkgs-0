From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Sat, 20 Jun 2026 00:42:00 +0000
Message-ID: <531299.c4755725548@nixpkgs.nixlore.dev>
In-Reply-To: <531299@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#issuecomment-4755725548
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 531299`
Commit: [`42c56240b4e40dd4bddf9805328db8b557219a55`](https://github.com/NixOS/nixpkgs/commit/42c56240b4e40dd4bddf9805328db8b557219a55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42c56240b4e40dd4bddf9805328db8b557219a55..pull/531299/head))
Merge: [`7dd7b9f5048b85fc8520a116bd2bec9d2b1592ff`](https://github.com/NixOS/nixpkgs/commit/7dd7b9f5048b85fc8520a116bd2bec9d2b1592ff)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/27854774228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/k18j19xig0b86j0a6nl0wy57sp7r3a68-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/k9nlrz3jbs39cipcrdj7dakxw4zh1dg8-ninjabrain-bot-1.5.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vslgb6lrww9d8ggvnn8n6rk0y20n8n7b-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/83z3zs6nj973yjljm7w8s8amcgqighaj-ninjabrain-bot-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ninjabrain-bot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ninjabrain-bot
