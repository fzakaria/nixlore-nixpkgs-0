From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lint-staged: 17.6.1 -> 17.6.2
Date: Fri, 27 Nov 2026 11:53:42 +0000
Message-ID: <594053.c7217598110@nixpkgs.nixlore.dev>
In-Reply-To: <594053@nixpkgs.nixlore.dev>
References: <594053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594053#issuecomment-7217598110
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594053`
Commit: [`ea11fe09a8754a2e86a382f4e9448f6621ee94da`](https://github.com/NixOS/nixpkgs/commit/ea11fe09a8754a2e86a382f4e9448f6621ee94da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea11fe09a8754a2e86a382f4e9448f6621ee94da..pull/594053/head))
Merge: [`9c6ad53c8e8dc1bf13351fc020b234992deb063a`](https://github.com/NixOS/nixpkgs/commit/9c6ad53c8e8dc1bf13351fc020b234992deb063a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993731279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1qbj7c1xfh9mrwnw1g8ic5z6y8xpp8d-lint-staged-17.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmimxyj3mnjifhib5km8xw5wnqngvscf-lint-staged-17.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9n2brcb2bgmvdlxv1vn12zcl9v6zdb8-lint-staged-17.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lint-staged

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lint-staged

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lint-staged
