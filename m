From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy-bin: 1.40.0 -> 1.40.1
Date: Fri, 23 Oct 2026 22:21:34 +0000
Message-ID: <577756.c6375898324@nixpkgs.nixlore.dev>
In-Reply-To: <577756@nixpkgs.nixlore.dev>
References: <577756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577756#issuecomment-6375898324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577756`
Commit: [`6df98fc447b891120bac49d009b7aaf079e2404e`](https://github.com/NixOS/nixpkgs/commit/6df98fc447b891120bac49d009b7aaf079e2404e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6df98fc447b891120bac49d009b7aaf079e2404e..pull/577756/head))
Merge: [`98b0c83051993ecef73c66328b8e12eff70882dd`](https://github.com/NixOS/nixpkgs/commit/98b0c83051993ecef73c66328b8e12eff70882dd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032307536/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2ravzhqi1448hccc2yh566d2qg8qhjj-envoy-bin-1.40.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jkv3xip359i8gf39nqgiqfi3pmlx4rxv-envoy-bin-1.40.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- envoy-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- envoy-bin
