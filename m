From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-creds: 2.1.0 -> 2.1.1
Date: Wed, 11 Nov 2026 11:35:49 +0000
Message-ID: <586189.c6794743895@nixpkgs.nixlore.dev>
In-Reply-To: <586189@nixpkgs.nixlore.dev>
References: <586189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586189#issuecomment-6794743895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586189`
Commit: [`74d0cf8ca80d13cf967a4db1b58f95545ea3c8f5`](https://github.com/NixOS/nixpkgs/commit/74d0cf8ca80d13cf967a4db1b58f95545ea3c8f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74d0cf8ca80d13cf967a4db1b58f95545ea3c8f5..pull/586189/head))
Merge: [`181fbbfd821de3ff073fbd9dbfab3e549cfe2858`](https://github.com/NixOS/nixpkgs/commit/181fbbfd821de3ff073fbd9dbfab3e549cfe2858)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012404278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smjixz7xh6jm8a9139wwf5a3i0rdb2jc-aws-sso-creds-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gazr55yix0ihdnqy81hn1izjs36ggxd4-aws-sso-creds-2.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vdydqbsyz9fclff5g8x2z0q9v70if2a-aws-sso-creds-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-sso-creds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-sso-creds

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aws-sso-creds
