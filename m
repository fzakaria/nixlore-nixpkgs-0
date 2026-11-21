From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.samuelcolvin.jinjahtml: 0.20.0 -> 0.21.0
Date: Sat, 21 Nov 2026 22:43:46 +0000
Message-ID: <591194.c7070384725@nixpkgs.nixlore.dev>
In-Reply-To: <591194@nixpkgs.nixlore.dev>
References: <591194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591194#issuecomment-7070384725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591194`
Commit: [`156505e6a56462308384382333c650531d2c517a`](https://github.com/NixOS/nixpkgs/commit/156505e6a56462308384382333c650531d2c517a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/156505e6a56462308384382333c650531d2c517a..pull/591194/head))
Merge: [`dd90c7705bacf508ac384a52aa1af63da3136816`](https://github.com/NixOS/nixpkgs/commit/dd90c7705bacf508ac384a52aa1af63da3136816)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44957708152/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lwva2wsxmpk49sl6dza0wjiz8gr6q6sn-vscode-extension-samuelcolvin-jinjahtml-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyh8k73f2cfpcbhv5n8nqwkf0fdjak8i-vscode-extension-samuelcolvin-jinjahtml-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjdppqncv9wwfmw4hyn3h1npnca2qijd-vscode-extension-samuelcolvin-jinjahtml-0.21.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.samuelcolvin.jinjahtml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.samuelcolvin.jinjahtml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.samuelcolvin.jinjahtml
