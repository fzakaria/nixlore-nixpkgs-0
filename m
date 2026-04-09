From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dn42-registry-wizard: 0.4.19 -> 0.4.20
Date: Thu, 09 Apr 2026 15:41:56 +0000
Message-ID: <508346.c4215526650@nixpkgs.nixlore.dev>
In-Reply-To: <508346@nixpkgs.nixlore.dev>
References: <508346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508346#issuecomment-4215526650
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508346`
Commit: [`b7f6edc092a35a0ba645fcc2e8699c8fb5baac90`](https://github.com/NixOS/nixpkgs/commit/b7f6edc092a35a0ba645fcc2e8699c8fb5baac90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7f6edc092a35a0ba645fcc2e8699c8fb5baac90..pull/508346/head))
Merge: [`f4a9d7f7f2e1c5576da1dd6e447861c61c6a1d59`](https://github.com/NixOS/nixpkgs/commit/f4a9d7f7f2e1c5576da1dd6e447861c61c6a1d59)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24198921727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508346-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/10n3m4cm9rfrpac4pw661c5knxfsn6k2-dn42-registry-wizard-0.4.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dn42-registry-wizard
