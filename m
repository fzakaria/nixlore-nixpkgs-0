From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shairport-sync: 5.5.2 -> 5.6, nqptp: 1.2.8 -> 1.2.9
Date: Sat, 24 Oct 2026 18:33:53 +0000
Message-ID: <574221.c6387988693@nixpkgs.nixlore.dev>
In-Reply-To: <574221@nixpkgs.nixlore.dev>
References: <574221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574221#issuecomment-6387988693
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 574221`
Commit: [`2aabd8a46fd9261d3cbbc5f95a53a33220aa56f2`](https://github.com/NixOS/nixpkgs/commit/2aabd8a46fd9261d3cbbc5f95a53a33220aa56f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2aabd8a46fd9261d3cbbc5f95a53a33220aa56f2..pull/574221/head))
Merge: [`62757f4839efba2235d17c9e09ffaee0297db9da`](https://github.com/NixOS/nixpkgs/commit/62757f4839efba2235d17c9e09ffaee0297db9da)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40121025637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vxfcw9gri8lgsxkb3ww5hcmrhwwd4s46-nqptp-1.2.9 \
  /nix/store/hd0wz7vvzq87j9hq2nbrdnzsh6srgypp-shairport-sync-5.6 \
  /nix/store/mclx6zjmi1lrc18mzgs2wgnq9vyh8k8g-shairport-sync-5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/z1dlx3l1x1y9bcrxhwrvx6p0kpwsfxa7-shairport-sync-5.6 \
  /nix/store/dfd5zgwrdxfigfxqb4bq26klckjz1iz4-nqptp-1.2.9 \
  /nix/store/090ibil31khzz3mmcs5h71nw7l3px8ys-shairport-sync-5.6
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- nqptp
- shairport-sync
- shairport-sync-airplay2

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- nqptp
- shairport-sync
- shairport-sync-airplay2
