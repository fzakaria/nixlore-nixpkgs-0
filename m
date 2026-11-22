From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: 6.10.0 -> 6.11.0
Date: Sun, 22 Nov 2026 20:06:38 +0000
Message-ID: <591672.c7084946736@nixpkgs.nixlore.dev>
In-Reply-To: <591672@nixpkgs.nixlore.dev>
References: <591672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591672#issuecomment-7084946736
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591672`
Commit: [`804be898f4024703f4cde9652bc7ea7da77b91a3`](https://github.com/NixOS/nixpkgs/commit/804be898f4024703f4cde9652bc7ea7da77b91a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/804be898f4024703f4cde9652bc7ea7da77b91a3..pull/591672/head))
Merge: [`ac1ce2f55db8c4562fd93b9148dd28a27263bc73`](https://github.com/NixOS/nixpkgs/commit/ac1ce2f55db8c4562fd93b9148dd28a27263bc73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45064345965/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8cvk8bpd77sq57whlpb5vfwhsb3wkhi-diylc-6.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7qqms6mchk5j1sww3liq0krwcrsxwww-diylc-6.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- diylc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- diylc
