From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-compare: 20261004 -> 20261123
Date: Sun, 22 Nov 2026 20:18:49 +0000
Message-ID: <591750.c7085146594@nixpkgs.nixlore.dev>
In-Reply-To: <591750@nixpkgs.nixlore.dev>
References: <591750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591750#issuecomment-7085146594
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591750`
Commit: [`d5fe5131a5d1bc5bb68dfa2122693c803a5a4cf9`](https://github.com/NixOS/nixpkgs/commit/d5fe5131a5d1bc5bb68dfa2122693c803a5a4cf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5fe5131a5d1bc5bb68dfa2122693c803a5a4cf9..pull/591750/head))
Merge: [`99daa8439921eaab9b3db5ec6f225a0c356e4908`](https://github.com/NixOS/nixpkgs/commit/99daa8439921eaab9b3db5ec6f225a0c356e4908)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45064144524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9809gs8ss3qk2yr1rndq9l7m9ndwdx02-video-compare-20261122
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72g5rna9v7y4i47573ns0kxx0jbb7h7w-video-compare-20261122
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xaqd8iczyvq0m6kqcndkj7rlsxwrqxj-video-compare-20261122
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- video-compare

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- video-compare

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- video-compare
