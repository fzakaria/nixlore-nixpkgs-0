From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.16.2 -> 3.16.3
Date: Fri, 31 Jul 2026 09:53:53 +0000
Message-ID: <547696.c5141622437@nixpkgs.nixlore.dev>
In-Reply-To: <547696@nixpkgs.nixlore.dev>
References: <547696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547696#issuecomment-5141622437
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547696`
Commit: [`caf070fb8e1acb2a1f61e3d927b8b0fe4ddb14af`](https://github.com/NixOS/nixpkgs/commit/caf070fb8e1acb2a1f61e3d927b8b0fe4ddb14af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caf070fb8e1acb2a1f61e3d927b8b0fe4ddb14af..pull/547696/head))
Merge: [`0935c487f9c2738c0b5d321541f94c3adf50ec6f`](https://github.com/NixOS/nixpkgs/commit/0935c487f9c2738c0b5d321541f94c3adf50ec6f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30621307977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/yiv991jmgj0if2lib4pf7h81mbkdxbwi-hmcl-3.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/iziszc5zdpffkv4lv4iia04ckrlw25gb-hmcl-3.16.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/sz2pqgi3gfiicycr0r0j3gkmcs5lj4pq-hmcl-3.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl
