From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipsw: 3.1.745 -> 3.1.758
Date: Tue, 24 Nov 2026 04:23:31 +0000
Message-ID: <592405.c7121975725@nixpkgs.nixlore.dev>
In-Reply-To: <592405@nixpkgs.nixlore.dev>
References: <592405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592405#issuecomment-7121975725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592405`
Commit: [`ef5d1211d28d9a2cd118acf1e9eb67a00732829f`](https://github.com/NixOS/nixpkgs/commit/ef5d1211d28d9a2cd118acf1e9eb67a00732829f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef5d1211d28d9a2cd118acf1e9eb67a00732829f..pull/592405/head))
Merge: [`e5cfc2771462c5c2a4c7b5f1c72f188418d6ead0`](https://github.com/NixOS/nixpkgs/commit/e5cfc2771462c5c2a4c7b5f1c72f188418d6ead0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324720706/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lpqgdiwi2c2s5iqmradwdwnc3iy2by2q-ipsw-3.1.750
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fznalb8ficbpc1j7bjyjr9lhw8vik94-ipsw-3.1.750
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yq3dhpk809zyjayqcvyq9q0bpb6qwdix-ipsw-3.1.750
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipsw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipsw

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ipsw
