From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] slskd: enable System.Threading.Mutex.UnsafeDefaultMutexScopeGlobal
Date: Sat, 21 Nov 2026 18:41:49 +0000
Message-ID: <588878.c7067444177@nixpkgs.nixlore.dev>
In-Reply-To: <588878@nixpkgs.nixlore.dev>
References: <588878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588878#issuecomment-7067444177
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 588878`
Commit: [`d2e80abb7321f61b2b2ea4d108a81715a8efe800`](https://github.com/NixOS/nixpkgs/commit/d2e80abb7321f61b2b2ea4d108a81715a8efe800) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2e80abb7321f61b2b2ea4d108a81715a8efe800..pull/588878/head))
Merge: [`f49f413b03a1f5de2f9c25a0422fa1edb08c9d2d`](https://github.com/NixOS/nixpkgs/commit/f49f413b03a1f5de2f9c25a0422fa1edb08c9d2d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44936575686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4nkygj82510n0sdpkswzjifym7pbnk3x-slskd-0.24.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6576vxsvk62cfn11dr9kb14bn12sm93i-slskd-0.24.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slskd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slskd
