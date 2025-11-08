From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: 0.7.0 -> 0.7.2
Date: Sat, 08 Nov 2025 20:23:17 +0000
Message-ID: <459614.c3506863126@nixpkgs.nixlore.dev>
In-Reply-To: <459614@nixpkgs.nixlore.dev>
References: <459614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459614#issuecomment-3506863126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459614`
Commit: [`d51ca62a5d927a6193c4c560d10b8aba57467756`](https://github.com/NixOS/nixpkgs/commit/d51ca62a5d927a6193c4c560d10b8aba57467756) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d51ca62a5d927a6193c4c560d10b8aba57467756..pull/459614/head))
Merge: [`e5393c83351636ce3bc33f88b6f509d7a264afee`](https://github.com/NixOS/nixpkgs/commit/e5393c83351636ce3bc33f88b6f509d7a264afee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19197876000

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459614-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2kbabj83gqf1z5zshqisbs2lg7fmv7vz-miro-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459614-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dyjvhfkgmla4vn4jww22dsprhvw4g444-miro-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
