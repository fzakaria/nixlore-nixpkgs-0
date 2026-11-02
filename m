From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant: 2.10.8 -> 2.10.9
Date: Mon, 02 Nov 2026 20:11:47 +0000
Message-ID: <581249.c6587348405@nixpkgs.nixlore.dev>
In-Reply-To: <581249@nixpkgs.nixlore.dev>
References: <581249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581249#issuecomment-6587348405
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 581249`
Commit: [`ab2703c1573a09ecb1698ea897287b0101b8297e`](https://github.com/NixOS/nixpkgs/commit/ab2703c1573a09ecb1698ea897287b0101b8297e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab2703c1573a09ecb1698ea897287b0101b8297e..pull/581249/head))
Merge: [`719fab213442e17af469ab461318bd90898807d6`](https://github.com/NixOS/nixpkgs/commit/719fab213442e17af469ab461318bd90898807d6)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41514692555/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/c68x8llxybjhaa6fzp5sm0rb84mi7506-music-assistant-2.10.9 \
  /nix/store/g0sdrkfhvxmbdym417z81kliii4adzj2-music-assistant-2.10.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/9gdj04rfvhfv0qyg28ifiq5qvvnlbb89-music-assistant-2.10.9-dist \
  /nix/store/g5hpaybav5ac055if2ip66rzciq43rr5-music-assistant-2.10.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- music-assistant
