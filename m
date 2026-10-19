From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-java-pack: 0.31.1 -> 0.31.2
Date: Mon, 19 Oct 2026 10:56:12 +0000
Message-ID: <575755.c6265584676@nixpkgs.nixlore.dev>
In-Reply-To: <575755@nixpkgs.nixlore.dev>
References: <575755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575755#issuecomment-6265584676
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575755`
Commit: [`7e5fbbb2507eab44a2b55ab18b06079e8778cd35`](https://github.com/NixOS/nixpkgs/commit/7e5fbbb2507eab44a2b55ab18b06079e8778cd35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e5fbbb2507eab44a2b55ab18b06079e8778cd35..pull/575755/head))
Merge: [`a9e13739bad99298d729ce84bd845665f596e0e1`](https://github.com/NixOS/nixpkgs/commit/a9e13739bad99298d729ce84bd845665f596e0e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39240502007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/402yhq7kmm8vrqzdjb8v0pj27wyqy3bk-vscode-extension-vscjava-vscode-java-pack-0.31.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzhybmvk8656az3kxwp9c3mvfd6zfv94-vscode-extension-vscjava-vscode-java-pack-0.31.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/achnlqlycm6qqy6z6wxfbairf2xqmzii-vscode-extension-vscjava-vscode-java-pack-0.31.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-java-pack
