From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundthread: init at 0.4.0-beta
Date: Wed, 18 Nov 2026 14:11:01 +0000
Message-ID: <479100.c6981035720@nixpkgs.nixlore.dev>
In-Reply-To: <479100@nixpkgs.nixlore.dev>
References: <479100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479100#issuecomment-6981035720
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 479100`
Commit: [`7ede7c2d6d619093659868279736a055b6a058f6`](https://github.com/NixOS/nixpkgs/commit/7ede7c2d6d619093659868279736a055b6a058f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ede7c2d6d619093659868279736a055b6a058f6..pull/479100/head))
Merge: [`d565ca541dc5e023a245026fc53d09c60aacc280`](https://github.com/NixOS/nixpkgs/commit/d565ca541dc5e023a245026fc53d09c60aacc280)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44319875736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/0l9ccs9477byv5g9p1clkjcvq0byh06m-soundthread-0.4.0-beta
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soundthread

---
### `aarch64-linux`

  :x: 1 package failed to build:

- soundthread
