From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-pup: 1.3.3 -> 2.5.1
Date: Wed, 18 Nov 2026 14:27:57 +0000
Message-ID: <589185.c6981467892@nixpkgs.nixlore.dev>
In-Reply-To: <589185@nixpkgs.nixlore.dev>
References: <589185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589185#issuecomment-6981467892
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589185`
Commit: [`907f9dab6f692f04c54708ee5888310857ecdd99`](https://github.com/NixOS/nixpkgs/commit/907f9dab6f692f04c54708ee5888310857ecdd99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/907f9dab6f692f04c54708ee5888310857ecdd99..pull/589185/head))
Merge: [`e1c05d7dc4688777612204386bd62d6f4702c035`](https://github.com/NixOS/nixpkgs/commit/e1c05d7dc4688777612204386bd62d6f4702c035)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44323932189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/7lznkrpqbxnay0mb9xx2gl71lqj8k5i4-datadog-pup-2.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zq60pjwr1hcyp7ys59pspzb074ipscnz-datadog-pup-2.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- datadog-pup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- datadog-pup
