From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: 0.4.4 -> 0.5.0
Date: Fri, 30 Oct 2026 05:26:25 +0000
Message-ID: <580386.c6515703111@nixpkgs.nixlore.dev>
In-Reply-To: <580386@nixpkgs.nixlore.dev>
References: <580386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580386#issuecomment-6515703111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580386`
Commit: [`249c4c5421713a27bb18def0490143fcbc5021ac`](https://github.com/NixOS/nixpkgs/commit/249c4c5421713a27bb18def0490143fcbc5021ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/249c4c5421713a27bb18def0490143fcbc5021ac..pull/580386/head))
Merge: [`3377607b21ecd8ac9cfe8b9b93bb9e4801c46fa7`](https://github.com/NixOS/nixpkgs/commit/3377607b21ecd8ac9cfe8b9b93bb9e4801c46fa7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41008214512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ky9dx6m0alq0iyf838frazdrkmf151x4-nwg-displays-0.5.0-dist \
  /nix/store/8q48j6xzmmbw6vn2bgwc5kpczc3wa7k1-nwg-displays-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhi6hxqxcz9wy233ahdlr67jj9k1vg93-nwg-displays-0.5.0-dist \
  /nix/store/kygpacdnlkmisa5bwq28ls48wffj288m-nwg-displays-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nwg-displays

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nwg-displays
