From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apl387: 2026-10-30 -> 2026-11-24
Date: Tue, 24 Nov 2026 04:36:40 +0000
Message-ID: <592375.c7122177164@nixpkgs.nixlore.dev>
In-Reply-To: <592375@nixpkgs.nixlore.dev>
References: <592375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592375#issuecomment-7122177164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592375`
Commit: [`d2bfde79a8321b2dab0ba1cf599c82390e8e22d4`](https://github.com/NixOS/nixpkgs/commit/d2bfde79a8321b2dab0ba1cf599c82390e8e22d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2bfde79a8321b2dab0ba1cf599c82390e8e22d4..pull/592375/head))
Merge: [`1e0b76bcafdf14e81e828defb659c01d789e2169`](https://github.com/NixOS/nixpkgs/commit/1e0b76bcafdf14e81e828defb659c01d789e2169)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326137995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dhhllq50jg8yga412krfyw7g6nzp42wn-apl387-2026-11-24-webfont \
  /nix/store/xh5bb0jgpcpbvy18qpxfkwy4a7rhf139-apl387-2026-11-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjms0b7qh9snnmdxl696hgbc1ny143px-apl387-2026-11-24 \
  /nix/store/v39dgs9rnraqvxkcc9nid9lfm38p81jh-apl387-2026-11-24-webfont
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr7qqikni9l1h6k5lirqr2g6zi9x0qjq-apl387-2026-11-24-webfont \
  /nix/store/xkqjvj70fzskkf64lk8m8xcc6b8n0rs1-apl387-2026-11-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- apl387

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- apl387

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apl387
