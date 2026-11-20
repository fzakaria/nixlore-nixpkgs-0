From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlgreet: 0.5.0 -> 77261f8e8c40045b0eb83b679e2d5288bdc03ab4
Date: Fri, 20 Nov 2026 21:06:02 +0000
Message-ID: <590234.c7050612088@nixpkgs.nixlore.dev>
In-Reply-To: <590234@nixpkgs.nixlore.dev>
References: <590234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590234#issuecomment-7050612088
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590234`
Commit: [`16bfbe66fe106c1268cc952cb69345fbac64f14e`](https://github.com/NixOS/nixpkgs/commit/16bfbe66fe106c1268cc952cb69345fbac64f14e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16bfbe66fe106c1268cc952cb69345fbac64f14e..pull/590234/head))
Merge: [`f9f72e8a31872449caba1ce451709472b89b22e2`](https://github.com/NixOS/nixpkgs/commit/f9f72e8a31872449caba1ce451709472b89b22e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816846020/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jfkg29k48fp8m4mn046ll4y6ni7w93p-wlgreet-77261f8e8c40045b0eb83b679e2d5288bdc03ab4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nrwr611li32746d58g961fcnxqinhl5a-wlgreet-77261f8e8c40045b0eb83b679e2d5288bdc03ab4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wlgreet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wlgreet
