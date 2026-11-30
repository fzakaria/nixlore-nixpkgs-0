From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: 0.17.11 -> 0.17.12
Date: Mon, 30 Nov 2026 00:01:34 +0000
Message-ID: <595237.c7264906002@nixpkgs.nixlore.dev>
In-Reply-To: <595237@nixpkgs.nixlore.dev>
References: <595237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595237#issuecomment-7264906002
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595237`
Commit: [`d2c223800649e86782fa57c565d95392f625ae33`](https://github.com/NixOS/nixpkgs/commit/d2c223800649e86782fa57c565d95392f625ae33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2c223800649e86782fa57c565d95392f625ae33..pull/595237/head))
Merge: [`c81300b149ecc9bcc18e4fa37ee1eb0a76eb8a8d`](https://github.com/NixOS/nixpkgs/commit/c81300b149ecc9bcc18e4fa37ee1eb0a76eb8a8d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324780798/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gypbps9n4mz834yp9mrl3q381702c7d-lightning-terminal-0.17.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ws8nv4pi5zglw2aasrlngzmn5vrap2fi-lightning-terminal-0.17.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffpvs1bc7h0919vwd77hnr8yyis046qa-lightning-terminal-0.17.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lightning-terminal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lightning-terminal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lightning-terminal
