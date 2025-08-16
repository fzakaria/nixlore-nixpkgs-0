From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi-power-menu: 0.3.0 -> 0.3.1, use makeBinaryWrapper
Date: Sat, 16 Aug 2025 12:58:20 +0000
Message-ID: <434220.c3193655083@nixpkgs.nixlore.dev>
In-Reply-To: <434220@nixpkgs.nixlore.dev>
References: <434220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434220#issuecomment-3193655083
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434220`
Commit: [`694bb7a3a2a9e6e5bc69fbbcf88767fc9ce2e7bc`](https://github.com/NixOS/nixpkgs/commit/694bb7a3a2a9e6e5bc69fbbcf88767fc9ce2e7bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/694bb7a3a2a9e6e5bc69fbbcf88767fc9ce2e7bc..pull/434220/head))
Merge: [`c588e409ddd8e22860899bf1a03e67c111f84499`](https://github.com/NixOS/nixpkgs/commit/c588e409ddd8e22860899bf1a03e67c111f84499)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17008574235

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434220-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1bi4lk9zd33y01p6xzvkawcwfkjhmqg5-wofi-power-menu-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434220-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g5s2r21sq8mbgxh1kwi5vf3kx1zbqxm5-wofi-power-menu-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wofi-power-menu
