From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avm: init at 1.0.0
Date: Mon, 01 Jun 2026 00:41:48 +0000
Message-ID: <526548.c4588750597@nixpkgs.nixlore.dev>
In-Reply-To: <526548@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548#issuecomment-4588750597
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526548`
Commit: [`c77758d38c74fbd83927564725a542c86a716ad5`](https://github.com/NixOS/nixpkgs/commit/c77758d38c74fbd83927564725a542c86a716ad5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c77758d38c74fbd83927564725a542c86a716ad5..pull/526548/head))
Merge: [`252f6ed109d60cc28bd953fa90726ccbf479c2ee`](https://github.com/NixOS/nixpkgs/commit/252f6ed109d60cc28bd953fa90726ccbf479c2ee)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/26728686526

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/0p8yqcicpqy1ss17jjs57p91rw19z05v-avm-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/6xbxxpcpfnghvdixrdij4fp2h8alang1-avm-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/kkvqcra84b6fdgcq3ccc07lvz1n5q092-avm-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526548-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/zw2grz2cbg21v3jz0krdc80ii3mm26dq-avm-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avm
