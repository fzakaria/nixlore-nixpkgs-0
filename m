From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: 0.15.18 -> 0.15.19
Date: Tue, 24 Nov 2026 20:38:38 +0000
Message-ID: <592550.c7143861045@nixpkgs.nixlore.dev>
In-Reply-To: <592550@nixpkgs.nixlore.dev>
References: <592550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592550#issuecomment-7143861045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592550`
Commit: [`802330fa5be0d30b75e5e5b8499e3edd5f714668`](https://github.com/NixOS/nixpkgs/commit/802330fa5be0d30b75e5e5b8499e3edd5f714668) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/802330fa5be0d30b75e5e5b8499e3edd5f714668..pull/592550/head))
Merge: [`b274aad5a3cf2a8ec04a2124f3d6220f5d1a0cb6`](https://github.com/NixOS/nixpkgs/commit/b274aad5a3cf2a8ec04a2124f3d6220f5d1a0cb6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45481510250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8q1f8ixrjv4rb7pqjqfpg3y1qdx3n1id-xremap-0.15.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8j2w3hrsknvx7z25ssmw976fvm7dvap0-xremap-0.15.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xremap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xremap
