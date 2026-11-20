From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: 2.2.8 -> 2.2.9
Date: Fri, 20 Nov 2026 20:59:43 +0000
Message-ID: <590642.c7050484524@nixpkgs.nixlore.dev>
In-Reply-To: <590642@nixpkgs.nixlore.dev>
References: <590642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590642#issuecomment-7050484524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590642`
Commit: [`2496be094683749a49b8719867f92c0a90ec40b7`](https://github.com/NixOS/nixpkgs/commit/2496be094683749a49b8719867f92c0a90ec40b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2496be094683749a49b8719867f92c0a90ec40b7..pull/590642/head))
Merge: [`f1173575af8aa7ef8af7293998ce749cc8023f8f`](https://github.com/NixOS/nixpkgs/commit/f1173575af8aa7ef8af7293998ce749cc8023f8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44814792660/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp0hrh8s2jq2cv33ypzm936s9x9x6k2w-portmaster-2.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2adhxfb1w0rfm01cijqly0h5fdn086i4-portmaster-2.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- portmaster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- portmaster
