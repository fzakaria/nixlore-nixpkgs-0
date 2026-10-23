From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarlett2: 0-unstable-2024-04-06 -> 1.0-unstable-2026-06-15
Date: Fri, 23 Oct 2026 11:04:36 +0000
Message-ID: <553278.c6363441313@nixpkgs.nixlore.dev>
In-Reply-To: <553278@nixpkgs.nixlore.dev>
References: <553278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553278#issuecomment-6363441313
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553278`
Commit: [`b63c22fcd15ef1a1f67750b922d65d7734453ef5`](https://github.com/NixOS/nixpkgs/commit/b63c22fcd15ef1a1f67750b922d65d7734453ef5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b63c22fcd15ef1a1f67750b922d65d7734453ef5..pull/553278/head))
Merge: [`26a96469cf96fa9ba4699b9a3628a29b47ebb740`](https://github.com/NixOS/nixpkgs/commit/26a96469cf96fa9ba4699b9a3628a29b47ebb740)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39940355608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h7jcpkpvg3rlnwbd9j8a5q7nc4kcyd2z-scarlett2-1.0-unstable-2026-06-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cbvikind6fffm1nsv9xi0cciybjs0p79-scarlett2-1.0-unstable-2026-06-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scarlett2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scarlett2

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
