From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Sun, 14 Jun 2026 15:42:19 +0000
Message-ID: <531299.c4702237935@nixpkgs.nixlore.dev>
In-Reply-To: <531299@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#issuecomment-4702237935
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 531299`
Commit: [`80cd464c1482fd101a0704da5ee18d4adfeee8e6`](https://github.com/NixOS/nixpkgs/commit/80cd464c1482fd101a0704da5ee18d4adfeee8e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80cd464c1482fd101a0704da5ee18d4adfeee8e6..pull/531299/head))
Merge: [`a7f36601177d68c9256ba3913876d5212ea85298`](https://github.com/NixOS/nixpkgs/commit/a7f36601177d68c9256ba3913876d5212ea85298)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/27503673251/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3lf7qclkvh2scrgl7mv5dv65x95h1vy6-ninjabrain-bot-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/z6wbw4pgk8hgz3ldbhib2h5gmkhms713-ninjabrain-bot-1.5.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/akmaziqddj5nhfz3n14km8dacwc6rjnr-ninjabrain-bot-1.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gvj09nfmambpj9admx5q15a0nypfdymi-ninjabrain-bot-1.5.2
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
