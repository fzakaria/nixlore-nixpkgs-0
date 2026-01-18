From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prek: 0.2.20 -> 0.2.30
Date: Sun, 18 Jan 2026 19:18:41 +0000
Message-ID: <480876.c3765634753@nixpkgs.nixlore.dev>
In-Reply-To: <480876@nixpkgs.nixlore.dev>
References: <480876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480876#issuecomment-3765634753
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480876`
Commit: [`fa9d9810bd60b8861ef5cd21a6c670163d676e8b`](https://github.com/NixOS/nixpkgs/commit/fa9d9810bd60b8861ef5cd21a6c670163d676e8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa9d9810bd60b8861ef5cd21a6c670163d676e8b..pull/480876/head))
Merge: [`800dcdd31a0b2ed415bf1656ef10ef9426f7d4fa`](https://github.com/NixOS/nixpkgs/commit/800dcdd31a0b2ed415bf1656ef10ef9426f7d4fa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21116944875

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480876-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s53a74x7nbnkgfwig5dldppnlqmjx3sc-prek-0.2.30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480876-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0aw6iwi9v1gxynqj2ca60hvx0iz4brvn-prek-0.2.30
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480876-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wyc7ndyymzlv9ch067zpc5qg1v5ff78q-prek-0.2.30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480876-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ml6g1bcc6swpawc2zxrikg4rn8i10zpk-prek-0.2.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prek

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prek
