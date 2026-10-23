From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reticulum-group-chat: 1.15.0 -> 1.17.3
Date: Fri, 23 Oct 2026 04:22:49 +0000
Message-ID: <557942.c6357321738@nixpkgs.nixlore.dev>
In-Reply-To: <557942@nixpkgs.nixlore.dev>
References: <557942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557942#issuecomment-6357321738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557942`
Commit: [`5410f77485e31f7e2f4cde7362df4adb5efdb9d6`](https://github.com/NixOS/nixpkgs/commit/5410f77485e31f7e2f4cde7362df4adb5efdb9d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5410f77485e31f7e2f4cde7362df4adb5efdb9d6..pull/557942/head))
Merge: [`b69efc8aafcd7722358210906a6b7227aa8b691b`](https://github.com/NixOS/nixpkgs/commit/b69efc8aafcd7722358210906a6b7227aa8b691b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899524436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls4f3w3k12hffmi2dkb194x6zncidhmz-reticulum-group-chat-1.17.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gyxljbns56nxa2bmxqp1w8cfxw2pqbsj-reticulum-group-chat-1.17.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7m5glljmlchma08fpzdrsnkzhz00xwa-reticulum-group-chat-1.17.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reticulum-group-chat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reticulum-group-chat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reticulum-group-chat
