From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: 44.247.1 -> 45.3.2
Date: Sun, 29 Nov 2026 01:30:30 +0000
Message-ID: <594559.c7248826873@nixpkgs.nixlore.dev>
In-Reply-To: <594559@nixpkgs.nixlore.dev>
References: <594559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594559#issuecomment-7248826873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594559`
Commit: [`f1a7c96750af4b66ec0cfda11fed5dec5990c656`](https://github.com/NixOS/nixpkgs/commit/f1a7c96750af4b66ec0cfda11fed5dec5990c656) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1a7c96750af4b66ec0cfda11fed5dec5990c656..pull/594559/head))
Merge: [`cff20cfd3abe3532907b129edac9874abb531f97`](https://github.com/NixOS/nixpkgs/commit/cff20cfd3abe3532907b129edac9874abb531f97)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46210032619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqpz31xgb6z7jxa96p0spqmnmmpwdk5l-renovate-45.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlflv1scj8y8h98biqw8g45arwg3gkrk-renovate-45.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynikd52c6wx3mijkp8b0ww6pq07v5rqd-renovate-45.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- renovate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- renovate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- renovate
