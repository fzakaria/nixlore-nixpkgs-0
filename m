From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-java: 1.37.3 -> 1.39.0
Date: Tue, 20 Oct 2026 16:28:24 +0000
Message-ID: <572673.c6295807118@nixpkgs.nixlore.dev>
In-Reply-To: <572673@nixpkgs.nixlore.dev>
References: <572673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572673#issuecomment-6295807118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572673`
Commit: [`a943e5d4f5ab5bc7b816f3cb48e7e4594325607f`](https://github.com/NixOS/nixpkgs/commit/a943e5d4f5ab5bc7b816f3cb48e7e4594325607f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a943e5d4f5ab5bc7b816f3cb48e7e4594325607f..pull/572673/head))
Merge: [`cdaa06c9d4e3e470205d178394656c512d4fe610`](https://github.com/NixOS/nixpkgs/commit/cdaa06c9d4e3e470205d178394656c512d4fe610)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39454926587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yd4m2dwjj4dv6kabv756mqqh9317wl0n-pulumi-java-1.37.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kgb53pn1plxanmv2wxsmfmfr7nqg227p-pulumi-java-1.37.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36w0pw6bhysrd05d4s1l55whzhxg2sdv-pulumi-java-1.37.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pulumiPackages.pulumi-java
