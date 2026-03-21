From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfr: init at 0.9.6
Date: Sat, 21 Mar 2026 17:54:52 +0000
Message-ID: <498626.c4103828299@nixpkgs.nixlore.dev>
In-Reply-To: <498626@nixpkgs.nixlore.dev>
References: <498626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498626#issuecomment-4103828299
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498626`
Commit: [`135b2c797d59e810cb43c3eb4d85fbfe9338c6d7`](https://github.com/NixOS/nixpkgs/commit/135b2c797d59e810cb43c3eb4d85fbfe9338c6d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/135b2c797d59e810cb43c3eb4d85fbfe9338c6d7..pull/498626/head))
Merge: [`b704b17c20c6df34842e2ce111cb542ed4b5931f`](https://github.com/NixOS/nixpkgs/commit/b704b17c20c6df34842e2ce111cb542ed4b5931f)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/23385139820

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/7qf8cfxbcd7jgwz1b89dl4bdi9kd2xsx-xfr-0.9.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/223skhbvnc8728yzi75g796sqx5agrx7-xfr-0.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
