From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ubridge: 1.2.3 -> 1.3.2
Date: Fri, 06 Nov 2026 01:56:44 +0000
Message-ID: <573174.c6674771548@nixpkgs.nixlore.dev>
In-Reply-To: <573174@nixpkgs.nixlore.dev>
References: <573174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573174#issuecomment-6674771548
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 573174`
Commit: [`6e4c72707ecb8aae8cced0f2433030a44e17756c`](https://github.com/NixOS/nixpkgs/commit/6e4c72707ecb8aae8cced0f2433030a44e17756c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e4c72707ecb8aae8cced0f2433030a44e17756c..pull/573174/head))
Merge: [`93c41c70ae139dd349fb7cb60c185bcc9326e48e`](https://github.com/NixOS/nixpkgs/commit/93c41c70ae139dd349fb7cb60c185bcc9326e48e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146852900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz83mzdb8vrlcrg9vis0z6y7ssyibqhg-ubridge-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzvyjbxvdb5zadpjiiiklnp9vf043231-ubridge-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ubridge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ubridge
