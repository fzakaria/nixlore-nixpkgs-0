From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: 5.53.0 -> 5.54.0
Date: Fri, 27 Nov 2026 05:55:31 +0000
Message-ID: <593391.c7211062932@nixpkgs.nixlore.dev>
In-Reply-To: <593391@nixpkgs.nixlore.dev>
References: <593391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593391#issuecomment-7211062932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593391`
Commit: [`2b1da37003d1ae7544079206f9e17d3f2ff8bea2`](https://github.com/NixOS/nixpkgs/commit/2b1da37003d1ae7544079206f9e17d3f2ff8bea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b1da37003d1ae7544079206f9e17d3f2ff8bea2..pull/593391/head))
Merge: [`0b5f03b37c520b06953da3eb23ffabaec0a313a8`](https://github.com/NixOS/nixpkgs/commit/0b5f03b37c520b06953da3eb23ffabaec0a313a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45948201259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4529m7a38vcc6ns3h3q54zn2lydki7y-camunda-modeler-5.54.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kci7zrs43jd1pmms4p0qggkl188c4kkx-camunda-modeler-5.54.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/icp45mib5v2xm08fpa4yvs7kfvfx5mfj-camunda-modeler-5.54.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- camunda-modeler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- camunda-modeler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- camunda-modeler
