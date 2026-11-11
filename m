From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: 9.6.80 -> 9.6.260
Date: Wed, 11 Nov 2026 11:00:42 +0000
Message-ID: <585906.c6794038684@nixpkgs.nixlore.dev>
In-Reply-To: <585906@nixpkgs.nixlore.dev>
References: <585906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585906#issuecomment-6794038684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585906`
Commit: [`1702b6f231956c038579df8c8aadc7928e34b96b`](https://github.com/NixOS/nixpkgs/commit/1702b6f231956c038579df8c8aadc7928e34b96b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1702b6f231956c038579df8c8aadc7928e34b96b..pull/585906/head))
Merge: [`966de04f71384c40bf4c24d5393764a23333001e`](https://github.com/NixOS/nixpkgs/commit/966de04f71384c40bf4c24d5393764a23333001e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008074197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jvmli672aqrc96vz94w5fx2qbkr8jmby-archon-lite-9.6.260
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmkpfhj4xmpj08nm35vg8svzws7zc4cg-archon-lite-9.6.260
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archon-lite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archon-lite
