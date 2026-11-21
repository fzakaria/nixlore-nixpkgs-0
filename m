From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptosfmt: 0.1.33 -> 0.1.34
Date: Sat, 21 Nov 2026 21:47:42 +0000
Message-ID: <591450.c7069724767@nixpkgs.nixlore.dev>
In-Reply-To: <591450@nixpkgs.nixlore.dev>
References: <591450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591450#issuecomment-7069724767
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591450`
Commit: [`b5ee23bad9a485fc22916bc7c6bbd934bef57486`](https://github.com/NixOS/nixpkgs/commit/b5ee23bad9a485fc22916bc7c6bbd934bef57486) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5ee23bad9a485fc22916bc7c6bbd934bef57486..pull/591450/head))
Merge: [`cb08a6b0cfea5935e8f54ff0bdf184c424e0b29e`](https://github.com/NixOS/nixpkgs/commit/cb08a6b0cfea5935e8f54ff0bdf184c424e0b29e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952547438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k1pmsal1hhcvmn4vj73g8inivq73ij9s-leptosfmt-0.1.34
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jaxyi5xvzhczxab8gahwl546npp3npgw-leptosfmt-0.1.34
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3fbissgjh1alpimqn4wr03qlr2qxzzg-leptosfmt-0.1.34
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leptosfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leptosfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- leptosfmt
