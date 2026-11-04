From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] archisteamfarm: 6.3.10.6 -> 6.3.11.7
Date: Wed, 04 Nov 2026 13:07:11 +0000
Message-ID: <583158.c6631424845@nixpkgs.nixlore.dev>
In-Reply-To: <583158@nixpkgs.nixlore.dev>
References: <583158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583158#issuecomment-6631424845
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 583158`
Commit: [`f6cee118debbffa02d5d3eef53b3070a763ab98e`](https://github.com/NixOS/nixpkgs/commit/f6cee118debbffa02d5d3eef53b3070a763ab98e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6cee118debbffa02d5d3eef53b3070a763ab98e..pull/583158/head))
Merge: [`071623063d206a4a91b921b4e25411ed52c7fbb7`](https://github.com/NixOS/nixpkgs/commit/071623063d206a4a91b921b4e25411ed52c7fbb7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41830929721/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/7qpcgbb0l02q354wci704b1z7m3iddgm-archisteamfarm-6.3.11.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/0knxmhs1w1xsrfmzz9rsp10rc490bgax-archisteamfarm-6.3.11.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/87cn6m7g6lbmy9spkgxgpfp8q0nrzd23-archisteamfarm-6.3.11.7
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- archisteamfarm
