From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kamailio: 6.1.3 -> 6.1.6
Date: Fri, 23 Oct 2026 07:57:24 +0000
Message-ID: <554880.c6360275933@nixpkgs.nixlore.dev>
In-Reply-To: <554880@nixpkgs.nixlore.dev>
References: <554880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554880#issuecomment-6360275933
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554880`
Commit: [`f5b9384e46a0dda2c7c1f1cfa4f9fef1e60a1870`](https://github.com/NixOS/nixpkgs/commit/f5b9384e46a0dda2c7c1f1cfa4f9fef1e60a1870) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5b9384e46a0dda2c7c1f1cfa4f9fef1e60a1870..pull/554880/head))
Merge: [`f00ead39da7686e1c1b663a9da5800a5ace3e52c`](https://github.com/NixOS/nixpkgs/commit/f00ead39da7686e1c1b663a9da5800a5ace3e52c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39920403385/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hq9asghm164nw5wy9ji4n4cnbvki5py3-kamailio-6.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw6vgvxw7aicq21pz6fabpc679h2i8jc-kamailio-6.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kamailio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kamailio

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
