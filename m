From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: 0.18.0 -> 0.19.0
Date: Sun, 22 Nov 2026 15:24:46 +0000
Message-ID: <591756.c7081282720@nixpkgs.nixlore.dev>
In-Reply-To: <591756@nixpkgs.nixlore.dev>
References: <591756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591756#issuecomment-7081282720
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 591756`
Commit: [`fac3ef71cc1f108131511f209f33b3c791981cbf`](https://github.com/NixOS/nixpkgs/commit/fac3ef71cc1f108131511f209f33b3c791981cbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fac3ef71cc1f108131511f209f33b3c791981cbf..pull/591756/head))
Merge: [`eec0dd730fdb5cd97386fa1fee37c73da6c5dae1`](https://github.com/NixOS/nixpkgs/commit/eec0dd730fdb5cd97386fa1fee37c73da6c5dae1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45036570837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ql4ib7nsl50sim65jarx1srgzy2bcl8f-moonshine-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nm31mwjlsp8c0i5f3drbgn7zclm9631x-moonshine-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moonshine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moonshine
