From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.34.4 -> 1.35.6
Date: Fri, 13 Nov 2026 07:39:15 +0000
Message-ID: <587415.c6847112462@nixpkgs.nixlore.dev>
In-Reply-To: <587415@nixpkgs.nixlore.dev>
References: <587415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587415#issuecomment-6847112462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587415`
Commit: [`5785b4b06c6fcbed8cb3987b31f43ea983dd43c3`](https://github.com/NixOS/nixpkgs/commit/5785b4b06c6fcbed8cb3987b31f43ea983dd43c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5785b4b06c6fcbed8cb3987b31f43ea983dd43c3..pull/587415/head))
Merge: [`427b70e6e1076766429c50901619a3721314a69a`](https://github.com/NixOS/nixpkgs/commit/427b70e6e1076766429c50901619a3721314a69a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43386324923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydkm3hv87wban66qxlgirimgxq58zir7-vscode-extension-ms-vscode-cpptools-1.35.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xpc7b3znc52lvnvbcdniwy2jaj0dilsn-vscode-extension-ms-vscode-cpptools-1.35.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0jsmz26sxdvqx86zz8j7f5i9k7c7pb6-vscode-extension-ms-vscode-cpptools-1.35.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.cpptools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.cpptools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode.cpptools
