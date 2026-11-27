From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.100.1 -> 4.100.2
Date: Fri, 27 Nov 2026 04:22:50 +0000
Message-ID: <593378.c7209750793@nixpkgs.nixlore.dev>
In-Reply-To: <593378@nixpkgs.nixlore.dev>
References: <593378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593378#issuecomment-7209750793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593378`
Commit: [`e0acd517e49e657d27df8724257de113a8b4df5a`](https://github.com/NixOS/nixpkgs/commit/e0acd517e49e657d27df8724257de113a8b4df5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0acd517e49e657d27df8724257de113a8b4df5a..pull/593378/head))
Merge: [`4fdb70601c8c9c2bcd8fc27a9ce966ef5bc3bd56`](https://github.com/NixOS/nixpkgs/commit/4fdb70601c8c9c2bcd8fc27a9ce966ef5bc3bd56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939397242/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjwl93kymccq3rd5hiwm9qda1f6bfbhb-exim-4.100.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/viw5qh1qdqap147ks2nljagp19vgkg04-exim-4.100.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- exim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- exim
