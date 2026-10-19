From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-checker-german: 2.3.4 -> 3.0.0
Date: Mon, 19 Oct 2026 10:28:55 +0000
Message-ID: <575807.c6265124711@nixpkgs.nixlore.dev>
In-Reply-To: <575807@nixpkgs.nixlore.dev>
References: <575807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575807#issuecomment-6265124711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575807`
Commit: [`cf3320ce932bbf33979235dd20d331c25e69c9bb`](https://github.com/NixOS/nixpkgs/commit/cf3320ce932bbf33979235dd20d331c25e69c9bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf3320ce932bbf33979235dd20d331c25e69c9bb..pull/575807/head))
Merge: [`47a40daeb4fc3e90a3b149384df4b0c72b0e65d7`](https://github.com/NixOS/nixpkgs/commit/47a40daeb4fc3e90a3b149384df4b0c72b0e65d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39236752672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/114b0y93z5vhzb37am6ljvlw46wcxpws-vscode-extension-streetsidesoftware-code-spell-checker-german-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/148w1grr74d2s3a9pfr5kp60yw9nvmdl-vscode-extension-streetsidesoftware-code-spell-checker-german-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvfx2dmvvnn1gd4yx1jx98agx6jgz8w5-vscode-extension-streetsidesoftware-code-spell-checker-german-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker-german

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker-german

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.streetsidesoftware.code-spell-checker-german
