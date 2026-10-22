From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengamepadui: 0.46.0 -> 0.46.1
Date: Thu, 22 Oct 2026 20:49:14 +0000
Message-ID: <562278.c6350996204@nixpkgs.nixlore.dev>
In-Reply-To: <562278@nixpkgs.nixlore.dev>
References: <562278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562278#issuecomment-6350996204
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562278`
Commit: [`f00f4e69141cc3ecfd00565d1682d12e296fe185`](https://github.com/NixOS/nixpkgs/commit/f00f4e69141cc3ecfd00565d1682d12e296fe185) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f00f4e69141cc3ecfd00565d1682d12e296fe185..pull/562278/head))
Merge: [`96070d97ffb09b4527335329bcc9e8e0e1d43ad7`](https://github.com/NixOS/nixpkgs/commit/96070d97ffb09b4527335329bcc9e8e0e1d43ad7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39838248613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3frvv1xg9mzws1ckdpx38ib4pcav2qfs-opengamepadui-0.46.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opengamepadui

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
