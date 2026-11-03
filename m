From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.10.3 -> 6.3.10.6
Date: Tue, 03 Nov 2026 10:20:21 +0000
Message-ID: <581241.c6601017633@nixpkgs.nixlore.dev>
In-Reply-To: <581241@nixpkgs.nixlore.dev>
References: <581241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581241#issuecomment-6601017633
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 581241`
Commit: [`7a175c16088789c9ed8af533e6bb98a81839e7e5`](https://github.com/NixOS/nixpkgs/commit/7a175c16088789c9ed8af533e6bb98a81839e7e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a175c16088789c9ed8af533e6bb98a81839e7e5..pull/581241/head))
Merge: [`bc8e9ffe4761ebbf49687016413b92dce94b732f`](https://github.com/NixOS/nixpkgs/commit/bc8e9ffe4761ebbf49687016413b92dce94b732f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41616571278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/m3wry7jx84f3x5ivcnjadzi0q3whwga0-archisteamfarm-6.3.10.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vw6dc6w58riabq91l685nkjjcwb6ijg7-archisteamfarm-6.3.10.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2j90q69klk50qfv0ilpvfn8mdimbld85-archisteamfarm-6.3.10.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- archisteamfarm
