From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.vscode-pylance: 2026.3.1 -> 2026.4.1
Date: Thu, 22 Oct 2026 06:27:19 +0000
Message-ID: <569277.c6334308266@nixpkgs.nixlore.dev>
In-Reply-To: <569277@nixpkgs.nixlore.dev>
References: <569277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569277#issuecomment-6334308266
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569277`
Commit: [`fa2815f7ebe4a9ff5f9bab65e885256887e9acf4`](https://github.com/NixOS/nixpkgs/commit/fa2815f7ebe4a9ff5f9bab65e885256887e9acf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa2815f7ebe4a9ff5f9bab65e885256887e9acf4..pull/569277/head))
Merge: [`824e693d1acbe94fe883d16996fb0abd9e47afda`](https://github.com/NixOS/nixpkgs/commit/824e693d1acbe94fe883d16996fb0abd9e47afda)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39609093846/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64vjv4n43pxi19rkafibcvnixygmsms9-vscode-extension-MS-python-vscode-pylance-2026.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ginq0cz3xd4196wpa2j8ccalxvwlrna1-vscode-extension-MS-python-vscode-pylance-2026.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ca083g4dxr30spg8kmmllwjwba7rysc-vscode-extension-MS-python-vscode-pylance-2026.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-pylance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-pylance

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.vscode-pylance
