From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: 0.16.1 -> 0.17.2
Date: Tue, 17 Nov 2026 15:04:08 +0000
Message-ID: <589178.c6951861347@nixpkgs.nixlore.dev>
In-Reply-To: <589178@nixpkgs.nixlore.dev>
References: <589178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589178#issuecomment-6951861347
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589178`
Commit: [`26b03fb86c8b60e4740e87788994113a0d733004`](https://github.com/NixOS/nixpkgs/commit/26b03fb86c8b60e4740e87788994113a0d733004) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26b03fb86c8b60e4740e87788994113a0d733004..pull/589178/head))
Merge: [`b62d73117c04edc89053cc6f6002fbf53530bc2a`](https://github.com/NixOS/nixpkgs/commit/b62d73117c04edc89053cc6f6002fbf53530bc2a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44106886225/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ylfc14wmc0qgl5pb4yvdh5dw61k1a6p6-moonshine-0.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/cl6m2wh87rzag7nnkds6psacm60s9s1m-moonshine-0.17.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moonshine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moonshine
