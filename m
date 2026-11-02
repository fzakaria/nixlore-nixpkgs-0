From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.coder.coder-remote: 1.16.4 -> 1.18.4
Date: Mon, 02 Nov 2026 09:52:19 +0000
Message-ID: <576017.c6574125686@nixpkgs.nixlore.dev>
In-Reply-To: <576017@nixpkgs.nixlore.dev>
References: <576017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576017#issuecomment-6574125686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576017`
Commit: [`afe4e261d453d1bf16d979fbb76c55aaa7d667ec`](https://github.com/NixOS/nixpkgs/commit/afe4e261d453d1bf16d979fbb76c55aaa7d667ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afe4e261d453d1bf16d979fbb76c55aaa7d667ec..pull/576017/head))
Merge: [`347ed692d615ffacbd5c6226f5dc11faad0fb865`](https://github.com/NixOS/nixpkgs/commit/347ed692d615ffacbd5c6226f5dc11faad0fb865)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423510245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2d57xyp57sqdy9snsf2k2dxpgd38b8z-vscode-extension-coder-coder-remote-1.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2vkfhp1a9c7kdpnic1zzc08vfydw93w-vscode-extension-coder-coder-remote-1.17.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xc3mbfqpd7jgj6kc1888z58xlfvlj9w1-vscode-extension-coder-coder-remote-1.17.2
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
