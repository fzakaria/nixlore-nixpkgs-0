From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paperless-ngx-erechnung: 0.1.3 -> 0.1.4
Date: Tue, 17 Nov 2026 15:30:44 +0000
Message-ID: <589529.c6952580551@nixpkgs.nixlore.dev>
In-Reply-To: <589529@nixpkgs.nixlore.dev>
References: <589529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589529#issuecomment-6952580551
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589529`
Commit: [`5b8ac75b647446f4529e1876227dc441b5eeb3d9`](https://github.com/NixOS/nixpkgs/commit/5b8ac75b647446f4529e1876227dc441b5eeb3d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b8ac75b647446f4529e1876227dc441b5eeb3d9..pull/589529/head))
Merge: [`f87b253e58e98698e45baf118b1a28fbd0ded2dd`](https://github.com/NixOS/nixpkgs/commit/f87b253e58e98698e45baf118b1a28fbd0ded2dd)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44112341214/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/fxq9l8s5afbkcjfk398n0gy9m565zixb-python3.13-paperless-ngx-erechnung-0.1.4-dist \
  /nix/store/4q8gpwi4zl2biv45gypg0zghaj1c69ij-python3.14-paperless-ngx-erechnung-0.1.4 \
  /nix/store/4y75bgbd9vn2pfl5sf5bxx2sxpwhmmdy-python3.14-paperless-ngx-erechnung-0.1.4-dist \
  /nix/store/2bxmkdhyqkf7wxdfxhzryv8x0xcjgi2c-python3.13-paperless-ngx-erechnung-0.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/08gp1yav522mf4rpa7qd64hdfbw4ab3s-python3.14-paperless-ngx-erechnung-0.1.4 \
  /nix/store/d8qi7nwhm6m3acvl00ra1dqkxrvwi7a0-python3.13-paperless-ngx-erechnung-0.1.4-dist \
  /nix/store/2k6v32wni1nj00lvxk4j2dqc5i7iz3wc-python3.14-paperless-ngx-erechnung-0.1.4-dist \
  /nix/store/hi4zs007mhnhgpfrxsgxx0q4k1hm9f9r-python3.13-paperless-ngx-erechnung-0.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.paperless-ngx-erechnung
- python314Packages.paperless-ngx-erechnung

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.paperless-ngx-erechnung
- python313Packages.paperless-ngx-erechnung
