From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Fri, 21 Nov 2025 05:07:05 +0000
Message-ID: <459764.c3561409488@nixpkgs.nixlore.dev>
In-Reply-To: <459764@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#issuecomment-3561409488
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459764`
Commit: [`b42a2f47c6008be1b84533af5405d87c7dbe8fd4`](https://github.com/NixOS/nixpkgs/commit/b42a2f47c6008be1b84533af5405d87c7dbe8fd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b42a2f47c6008be1b84533af5405d87c7dbe8fd4..pull/459764/head))
Merge: [`abf50d01cfb09daeef33a0330edbf5ad6da4bb23`](https://github.com/NixOS/nixpkgs/commit/abf50d01cfb09daeef33a0330edbf5ad6da4bb23)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19560459008

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459764-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7psn66iw6r0a9qqgafcvv60sfqpvk8pq-telegram-delete-all-messages-0.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459764-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blhbz478kycdh9affdmdhz3l6r72c1sl-telegram-delete-all-messages-0.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459764-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7inkh3xsdls36r1hmh2zqxx77qqnhlf-telegram-delete-all-messages-0.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459764-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkg7pb6qcqblr0dlf6nphrg953gphgyz-telegram-delete-all-messages-0.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telegram-delete-all-messages

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- telegram-delete-all-messages

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telegram-delete-all-messages

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telegram-delete-all-messages
