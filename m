From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] archisteamfarm: 6.3.8.4 -> 6.3.9.6
Date: Tue, 03 Nov 2026 01:12:43 +0000
Message-ID: <582480.c6592745723@nixpkgs.nixlore.dev>
In-Reply-To: <582480@nixpkgs.nixlore.dev>
References: <582480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582480#issuecomment-6592745723
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582480`
Commit: [`9dcdafa7dbcdbae7863aae4eaa5b0956a3b84fcd`](https://github.com/NixOS/nixpkgs/commit/9dcdafa7dbcdbae7863aae4eaa5b0956a3b84fcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dcdafa7dbcdbae7863aae4eaa5b0956a3b84fcd..pull/582480/head))
Merge: [`79c2fcfa1d5e46f2aa1a4bf68d7875785047045c`](https://github.com/NixOS/nixpkgs/commit/79c2fcfa1d5e46f2aa1a4bf68d7875785047045c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41557779005/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/xjd4cw7g41s6lbsa115pzd5zrjivsg3p-archisteamfarm-6.3.9.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/kw75jldq1c6v44ga5pgxp5yd6jnnnn5v-archisteamfarm-6.3.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm
