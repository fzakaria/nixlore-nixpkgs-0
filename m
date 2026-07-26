From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neural-amp-modeler-lv2: 0.1.4 -> 0.2.3
Date: Sun, 26 Jul 2026 10:14:07 +0000
Message-ID: <545895.c5083041318@nixpkgs.nixlore.dev>
In-Reply-To: <545895@nixpkgs.nixlore.dev>
References: <545895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545895#issuecomment-5083041318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545895`
Commit: [`72d54f0473d4eec7ef0374e085e0cff7ab384948`](https://github.com/NixOS/nixpkgs/commit/72d54f0473d4eec7ef0374e085e0cff7ab384948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72d54f0473d4eec7ef0374e085e0cff7ab384948..pull/545895/head))
Merge: [`2e6f7e76469d63b76391ded727215f1732e7f8c8`](https://github.com/NixOS/nixpkgs/commit/2e6f7e76469d63b76391ded727215f1732e7f8c8)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/30197716541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/2rhwwizp207lj7ln0y3hiz4dzscj4xi3-neural-amp-modeler-lv2-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/1gskzlk0va4k1442cszrac7cg6ir5cdk-neural-amp-modeler-lv2-0.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/mmb3vdb69m0l8zywlqxanz9sz2wczhsl-neural-amp-modeler-lv2-0.2.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- neural-amp-modeler-lv2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- neural-amp-modeler-lv2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- neural-amp-modeler-lv2
