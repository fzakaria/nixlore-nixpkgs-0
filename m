From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dump1090-fa: 10.2 -> 11.1
Date: Fri, 24 Jul 2026 20:29:02 +0000
Message-ID: <545152.c5074091266@nixpkgs.nixlore.dev>
In-Reply-To: <545152@nixpkgs.nixlore.dev>
References: <545152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545152#issuecomment-5074091266
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545152`
Commit: [`674fde24840ac559cd7424edc08d9d24ffa6dbdb`](https://github.com/NixOS/nixpkgs/commit/674fde24840ac559cd7424edc08d9d24ffa6dbdb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/674fde24840ac559cd7424edc08d9d24ffa6dbdb..pull/545152/head))
Merge: [`5b43b3894ab0462341c788afbc193c5f6c4f06cb`](https://github.com/NixOS/nixpkgs/commit/5b43b3894ab0462341c788afbc193c5f6c4f06cb)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/30123993014/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/pdwgcm458sc81hznsni17r6191i4ak4b-dump1090-11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/023kiwdmks6h158rnxdiqyfipnsacwqd-dump1090-11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/igghfnrlils7p47fvy4dd7bk0n7j1pvf-dump1090-11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dump1090-fa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dump1090-fa
