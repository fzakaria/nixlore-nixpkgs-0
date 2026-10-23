From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benthos: 4.77.0 -> 4.84.0
Date: Fri, 23 Oct 2026 03:37:33 +0000
Message-ID: <558588.c6356779111@nixpkgs.nixlore.dev>
In-Reply-To: <558588@nixpkgs.nixlore.dev>
References: <558588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558588#issuecomment-6356779111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558588`
Commit: [`673ad620dc3031cb79a5a46afca990b721736225`](https://github.com/NixOS/nixpkgs/commit/673ad620dc3031cb79a5a46afca990b721736225) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/673ad620dc3031cb79a5a46afca990b721736225..pull/558588/head))
Merge: [`2c43b17f0bbb2396b93f201f70ffbb2357dba5c8`](https://github.com/NixOS/nixpkgs/commit/2c43b17f0bbb2396b93f201f70ffbb2357dba5c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39895376052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2cm1gfkyvb6b5w71f9jqi88b4chkyhh6-benthos-4.81.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc515rqhmihmx8rv7shj43sbxcxm9ljb-benthos-4.81.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60xg66bq79jkhq4jmnrc4mk0d51lm8y5-benthos-4.81.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- benthos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- benthos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- benthos
