From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyradiomics: 3.1.0 -> 3.1.1a3
Date: Thu, 22 Oct 2026 17:53:17 +0000
Message-ID: <563127.c6347501755@nixpkgs.nixlore.dev>
In-Reply-To: <563127@nixpkgs.nixlore.dev>
References: <563127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563127#issuecomment-6347501755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563127`
Commit: [`0666482e3e7fc11217ec6f1d3532492d85fe2a5e`](https://github.com/NixOS/nixpkgs/commit/0666482e3e7fc11217ec6f1d3532492d85fe2a5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0666482e3e7fc11217ec6f1d3532492d85fe2a5e..pull/563127/head))
Merge: [`d34a1f5d9986a0ed8b7770168afc63f03c72d3b6`](https://github.com/NixOS/nixpkgs/commit/d34a1f5d9986a0ed8b7770168afc63f03c72d3b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39825405722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xs480fyk5j55rs0n2cwnf65x5a1sm5ci-python3.13-pyradiomics-3.1.1a3 \
  /nix/store/02s33vfnkgx5z6pxfqpvy0fxrs63h4yi-python3.14-pyradiomics-3.1.1a3 \
  /nix/store/xgzb352k0vwi08f07fazyvyhsxqhhk4j-python3.13-pyradiomics-3.1.1a3-dist \
  /nix/store/jnzvw9ljkkmdfn1i090yp3dpnh2sqfxs-python3.14-pyradiomics-3.1.1a3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pyradiomics
- python313Packages.pyradiomics

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
