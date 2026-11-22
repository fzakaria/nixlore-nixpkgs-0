From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rangav.vscode-thunder-client: 3.2.4 -> 3.2.6
Date: Sun, 22 Nov 2026 09:41:06 +0000
Message-ID: <591511.c7077303964@nixpkgs.nixlore.dev>
In-Reply-To: <591511@nixpkgs.nixlore.dev>
References: <591511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591511#issuecomment-7077303964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591511`
Commit: [`90015886f02be0dbc286ac07f2184f49696cb801`](https://github.com/NixOS/nixpkgs/commit/90015886f02be0dbc286ac07f2184f49696cb801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90015886f02be0dbc286ac07f2184f49696cb801..pull/591511/head))
Merge: [`6150422770e49e093c4c15d0e63aaea7eb3571ba`](https://github.com/NixOS/nixpkgs/commit/6150422770e49e093c4c15d0e63aaea7eb3571ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007693239/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84cy92x6s9ggphli7llvvpw8zx6hzan3-vscode-extension-rangav-vscode-thunder-client-3.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jp7dmifg0fdh00m1lk12h4ywrzrr141-vscode-extension-rangav-vscode-thunder-client-3.2.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmbc7vdqhm88x1bagwfrrby7yck499zs-vscode-extension-rangav-vscode-thunder-client-3.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.rangav.vscode-thunder-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.rangav.vscode-thunder-client

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.rangav.vscode-thunder-client
