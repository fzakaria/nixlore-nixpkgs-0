From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbedit: 15.5.5 -> 16.0.3
Date: Sun, 30 Aug 2026 19:00:15 +0000
Message-ID: <558133.c5470641978@nixpkgs.nixlore.dev>
In-Reply-To: <558133@nixpkgs.nixlore.dev>
References: <558133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558133#issuecomment-5470641978
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#558133](https://github.com/NixOS/nixpkgs/pull/558133)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558133`
Commit: [`60b8b61f3b71cd405fe95bb2cdc82a34b9d5d7e4`](https://github.com/NixOS/nixpkgs/commit/60b8b61f3b71cd405fe95bb2cdc82a34b9d5d7e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60b8b61f3b71cd405fe95bb2cdc82a34b9d5d7e4..pull/558133/head))
Merge: [`391a57dd38aa7ebd6618136c4140f11f2ab970a0`](https://github.com/NixOS/nixpkgs/commit/391a57dd38aa7ebd6618136c4140f11f2ab970a0)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33329356575/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/cq6c7sfgd62xic0zza54hr86wga65zdc-bbedit-16.0.3
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bbedit
