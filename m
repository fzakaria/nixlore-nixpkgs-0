From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker2: 2.260723.0 -> 260808.2
Date: Fri, 23 Oct 2026 08:06:14 +0000
Message-ID: <554781.c6360419239@nixpkgs.nixlore.dev>
In-Reply-To: <554781@nixpkgs.nixlore.dev>
References: <554781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554781#issuecomment-6360419239
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554781`
Commit: [`c1f80f104bae39ff0d856ad11c910ba0b7fb2969`](https://github.com/NixOS/nixpkgs/commit/c1f80f104bae39ff0d856ad11c910ba0b7fb2969) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1f80f104bae39ff0d856ad11c910ba0b7fb2969..pull/554781/head))
Merge: [`00ff2990810d9b22b1e483b8376c76d33c36487d`](https://github.com/NixOS/nixpkgs/commit/00ff2990810d9b22b1e483b8376c76d33c36487d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39921496836/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfr9qmjdq1hba9x8ys2alsbvwgy2n8rp-gridtracker2-260808.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzgxm6py3shkwna3xy4ma8r3s5y0a3qi-gridtracker2-260808.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7lnxzz9bffk18rcv315dj4yp0f2z0gxp-gridtracker2-260808.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gridtracker2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gridtracker2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gridtracker2
