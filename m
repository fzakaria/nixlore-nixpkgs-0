From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parla: 0.10.6 -> 0.10.8
Date: Thu, 12 Nov 2026 15:00:14 +0000
Message-ID: <587138.c6827154865@nixpkgs.nixlore.dev>
In-Reply-To: <587138@nixpkgs.nixlore.dev>
References: <587138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587138#issuecomment-6827154865
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587138`
Commit: [`75e2f99c47128c5ef71f3bdc9e579bd5c70dd096`](https://github.com/NixOS/nixpkgs/commit/75e2f99c47128c5ef71f3bdc9e579bd5c70dd096) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75e2f99c47128c5ef71f3bdc9e579bd5c70dd096..pull/587138/head))
Merge: [`bd68b457bed16a5fcae8d498341c3962562eb8f5`](https://github.com/NixOS/nixpkgs/commit/bd68b457bed16a5fcae8d498341c3962562eb8f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242346801/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5y1d40rcmw580as0cj1hvj68abb3l2j4-parla-0.10.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4klkskdxc8lj5bq644jvnjacbrbi273-parla-0.10.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parla

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parla
