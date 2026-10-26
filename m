From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 5.0.3.0 -> 5.0.4.2
Date: Mon, 26 Oct 2026 04:18:18 +0000
Message-ID: <565852.c6408121780@nixpkgs.nixlore.dev>
In-Reply-To: <565852@nixpkgs.nixlore.dev>
References: <565852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565852#issuecomment-6408121780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565852`
Commit: [`18e9044302d1b7fde318d72e03503be71e1ae16f`](https://github.com/NixOS/nixpkgs/commit/18e9044302d1b7fde318d72e03503be71e1ae16f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18e9044302d1b7fde318d72e03503be71e1ae16f..pull/565852/head))
Merge: [`45eb809a698c14d1e11c37e476246b5ecfebe62b`](https://github.com/NixOS/nixpkgs/commit/45eb809a698c14d1e11c37e476246b5ecfebe62b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267494668/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d48xi3d61sfv01iqaf4s4vgpgfxdaspq-amnezia-vpn-5.0.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2x1j24n9gwcfh8synlr1x33qh054jfdb-amnezia-vpn-5.0.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn
