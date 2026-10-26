From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: 6.2.0 -> 6.10.0
Date: Mon, 26 Oct 2026 21:26:34 +0000
Message-ID: <555509.c6427729588@nixpkgs.nixlore.dev>
In-Reply-To: <555509@nixpkgs.nixlore.dev>
References: <555509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555509#issuecomment-6427729588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555509`
Commit: [`20e0dbc6d0db3c20bea7b0c7b38dc891a1191fb3`](https://github.com/NixOS/nixpkgs/commit/20e0dbc6d0db3c20bea7b0c7b38dc891a1191fb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20e0dbc6d0db3c20bea7b0c7b38dc891a1191fb3..pull/555509/head))
Merge: [`5bdcd96e8f912ece22dee159e628236d9f77fffb`](https://github.com/NixOS/nixpkgs/commit/5bdcd96e8f912ece22dee159e628236d9f77fffb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404036655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1gaa82havxrq37hwaq9hhsix776g0rh-diylc-6.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7g5rc3rb10rvk2gr8zwsbg64n99add29-diylc-6.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diylc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diylc
