From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-tui: 0.1.25 -> 0.1.26
Date: Sun, 29 Nov 2026 00:00:59 +0000
Message-ID: <594763.c7247813983@nixpkgs.nixlore.dev>
In-Reply-To: <594763@nixpkgs.nixlore.dev>
References: <594763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594763#issuecomment-7247813983
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594763`
Commit: [`fdd6d8333b73562796c6ab1e38ccc72650835052`](https://github.com/NixOS/nixpkgs/commit/fdd6d8333b73562796c6ab1e38ccc72650835052) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fdd6d8333b73562796c6ab1e38ccc72650835052..pull/594763/head))
Merge: [`9f6abd15f689f5270c3bf07971ea0ce20de5ae0e`](https://github.com/NixOS/nixpkgs/commit/9f6abd15f689f5270c3bf07971ea0ce20de5ae0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203896176/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7smwhm737wvp7y5slbisr235xkhml63z-crates-tui-0.1.26
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9irg9p3a2ziw6vsz4450hrblz46s84cp-crates-tui-0.1.26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crates-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- crates-tui
