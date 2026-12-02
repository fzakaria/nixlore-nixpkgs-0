From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paperless-ngx-erechnung: 0.1.4 -> 0.1.5
Date: Wed, 02 Dec 2026 00:15:04 +0000
Message-ID: <596218.c7330321987@nixpkgs.nixlore.dev>
In-Reply-To: <596218@nixpkgs.nixlore.dev>
References: <596218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596218#issuecomment-7330321987
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 596218`
Commit: [`58b508548972a5de24b7e3cfc5a3848cf6e958d7`](https://github.com/NixOS/nixpkgs/commit/58b508548972a5de24b7e3cfc5a3848cf6e958d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58b508548972a5de24b7e3cfc5a3848cf6e958d7..pull/596218/head))
Merge: [`db915b7937d7d113b5a24cbede3305a634e858ac`](https://github.com/NixOS/nixpkgs/commit/db915b7937d7d113b5a24cbede3305a634e858ac)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/46776788239/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/wlxb0ldf3ggimf3bycbfy8z47q75fyz5-python3.13-paperless-ngx-erechnung-0.1.5-dist \
  /nix/store/8afzgd7ckr70bjzycrrja2dc1iqxjv8v-python3.13-paperless-ngx-erechnung-0.1.5 \
  /nix/store/30fj4xnhklfapjzd2lsalwbw27bff8jy-python3.14-paperless-ngx-erechnung-0.1.5 \
  /nix/store/zhvdqpkabb28dl9m655bq74qivsl5n4y-python3.14-paperless-ngx-erechnung-0.1.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/g0vhp8w9qp57yzlgy8j7rk3m697a8v2h-python3.13-paperless-ngx-erechnung-0.1.5 \
  /nix/store/hjb2q90q1c49dnzxbcifpf24rn6cak4x-python3.13-paperless-ngx-erechnung-0.1.5-dist \
  /nix/store/80d0b71dsr0rg2l0hjy2rlgjhhhciavl-python3.14-paperless-ngx-erechnung-0.1.5-dist \
  /nix/store/7hrafq7sbkh93q42w3ii4h81xsyncdgv-python3.14-paperless-ngx-erechnung-0.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.paperless-ngx-erechnung
- python313Packages.paperless-ngx-erechnung

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.paperless-ngx-erechnung
- python313Packages.paperless-ngx-erechnung
