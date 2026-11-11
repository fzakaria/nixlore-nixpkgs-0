From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-java: 3.5.11 -> 4.0.0
Date: Wed, 11 Nov 2026 11:35:07 +0000
Message-ID: <586242.c6794729912@nixpkgs.nixlore.dev>
In-Reply-To: <586242@nixpkgs.nixlore.dev>
References: <586242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586242#issuecomment-6794729912
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586242`
Commit: [`b8b05867939a50e57b0320e73f8322078e1bc0a8`](https://github.com/NixOS/nixpkgs/commit/b8b05867939a50e57b0320e73f8322078e1bc0a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8b05867939a50e57b0320e73f8322078e1bc0a8..pull/586242/head))
Merge: [`9d70ad4e1528804ce124a125ed920b06772667db`](https://github.com/NixOS/nixpkgs/commit/9d70ad4e1528804ce124a125ed920b06772667db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012318651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1rdqxzc5plpcrdlr9aazcj96izasirq-mariadb-connector-java-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kq1qc8pvgrbvr9n8cj214m4wwa00v74-mariadb-connector-java-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkja5f5jvq2zhm37wrrqq8yn4s9i1a7k-mariadb-connector-java-4.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mariadb-connector-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mariadb-connector-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mariadb-connector-java
