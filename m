From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: 0.9.11.0 -> 0.9.11.1
Date: Sun, 29 Nov 2026 05:45:26 +0000
Message-ID: <594834.c7251441482@nixpkgs.nixlore.dev>
In-Reply-To: <594834@nixpkgs.nixlore.dev>
References: <594834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594834#issuecomment-7251441482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594834`
Commit: [`7f2cfe301cf0e3b77c098d2679bc8828321050b0`](https://github.com/NixOS/nixpkgs/commit/7f2cfe301cf0e3b77c098d2679bc8828321050b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f2cfe301cf0e3b77c098d2679bc8828321050b0..pull/594834/head))
Merge: [`39d6c0eb67bd363bc1ba5cbdc52b5a3925e374fd`](https://github.com/NixOS/nixpkgs/commit/39d6c0eb67bd363bc1ba5cbdc52b5a3925e374fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230348234/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz6ixz0x5v9digyy0bnbl2kv7g4rrsk8-krohnkite-0.9.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zsfwx7knk79083q3y1kdx520fk3xmzb2-krohnkite-0.9.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdePackages.krohnkite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdePackages.krohnkite
