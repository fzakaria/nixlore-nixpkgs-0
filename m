From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.coder.coder-remote: 1.16.4 -> 1.18.4
Date: Sun, 25 Oct 2026 11:02:26 +0000
Message-ID: <576017.c6396816915@nixpkgs.nixlore.dev>
In-Reply-To: <576017@nixpkgs.nixlore.dev>
References: <576017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576017#issuecomment-6396816915
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576017`
Commit: [`7ddfdb0dc24b09e16d96e8e3016b756288e3dd3e`](https://github.com/NixOS/nixpkgs/commit/7ddfdb0dc24b09e16d96e8e3016b756288e3dd3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ddfdb0dc24b09e16d96e8e3016b756288e3dd3e..pull/576017/head))
Merge: [`4934d94b10fe2e375abecf041a879eda03f34c80`](https://github.com/NixOS/nixpkgs/commit/4934d94b10fe2e375abecf041a879eda03f34c80)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40186191398/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjpgiy7qzfhhf1ka4y3jd0z6zkrdzc1f-vscode-extension-coder-coder-remote-1.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n84ka41wnzls19j5zflaf8iprrb21kg9-vscode-extension-coder-coder-remote-1.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9jrmn4riv1gg2mg4sgd258ldr98a32a-vscode-extension-coder-coder-remote-1.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.coder.coder-remote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.coder.coder-remote

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.coder.coder-remote
