From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-mqtt-forwarder: 4.6.1 -> 4.7.0-test.2
Date: Sun, 25 Oct 2026 08:44:20 +0000
Message-ID: <578351.c6395544898@nixpkgs.nixlore.dev>
In-Reply-To: <578351@nixpkgs.nixlore.dev>
References: <578351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578351#issuecomment-6395544898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578351`
Commit: [`c116144b26a6f085b8a821406cb2c7d476c1b104`](https://github.com/NixOS/nixpkgs/commit/c116144b26a6f085b8a821406cb2c7d476c1b104) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c116144b26a6f085b8a821406cb2c7d476c1b104..pull/578351/head))
Merge: [`0783b46ddedc65f820e57f5b27cd6c108c70b91b`](https://github.com/NixOS/nixpkgs/commit/0783b46ddedc65f820e57f5b27cd6c108c70b91b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40173617519/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jl06n0hy3s9lyr9b2g1d08ywm0bs5mqi-chirpstack-mqtt-forwarder-4.7.0-test.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnpbmw7rq6h12y12sk4ixwpph1xnzmzs-chirpstack-mqtt-forwarder-4.7.0-test.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rcyn4pqx7fks9q3d6ixz064ka49j62n-chirpstack-mqtt-forwarder-4.7.0-test.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chirpstack-mqtt-forwarder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chirpstack-mqtt-forwarder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chirpstack-mqtt-forwarder
