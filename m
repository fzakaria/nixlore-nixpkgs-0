From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 2.2.1 -> 2.2.2
Date: Thu, 22 Oct 2026 23:52:19 +0000
Message-ID: <561430.c6353916321@nixpkgs.nixlore.dev>
In-Reply-To: <561430@nixpkgs.nixlore.dev>
References: <561430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561430#issuecomment-6353916321
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561430`
Commit: [`0350f7286d93ecf5a0563c6bbf778f62df8f77e6`](https://github.com/NixOS/nixpkgs/commit/0350f7286d93ecf5a0563c6bbf778f62df8f77e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0350f7286d93ecf5a0563c6bbf778f62df8f77e6..pull/561430/head))
Merge: [`bf131d7d27ac5195880179a4ba1799fe5254c3aa`](https://github.com/NixOS/nixpkgs/commit/bf131d7d27ac5195880179a4ba1799fe5254c3aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39873971331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6vnjz36av51d395grldha9hwb0hcd05n-visualvm-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1b7jvfi94xw6s0cbb75a4lky7yvz4nw-visualvm-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7w0z2qizzickhs2mwayf6hzk4aam3w0m-visualvm-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- visualvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- visualvm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- visualvm
