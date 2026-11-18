From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: 0-unstable-2026-11-05 -> 0-unstable-2026-11-14
Date: Wed, 18 Nov 2026 18:30:40 +0000
Message-ID: <589877.c6987808526@nixpkgs.nixlore.dev>
In-Reply-To: <589877@nixpkgs.nixlore.dev>
References: <589877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589877#issuecomment-6987808526
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589877`
Commit: [`f229a892a70034cc95cc7b9fd1830cf190d938fe`](https://github.com/NixOS/nixpkgs/commit/f229a892a70034cc95cc7b9fd1830cf190d938fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f229a892a70034cc95cc7b9fd1830cf190d938fe..pull/589877/head))
Merge: [`e0ecf40956e57ea33c82d9cc74803d9d6fbb8e45`](https://github.com/NixOS/nixpkgs/commit/e0ecf40956e57ea33c82d9cc74803d9d6fbb8e45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44368861985/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rwmhw5xp7mds6d3p7zc87h4hr99brz3-seconlay-0-unstable-2026-11-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vq7b590wagaxzgpqd9ih04zdr06yjrfz-seconlay-0-unstable-2026-11-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seconlay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- seconlay
