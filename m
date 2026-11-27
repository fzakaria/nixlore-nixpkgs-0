From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.grapecity.gc-excelviewer: 4.2.66 -> 4.2.67
Date: Fri, 27 Nov 2026 22:51:56 +0000
Message-ID: <594225.c7229680618@nixpkgs.nixlore.dev>
In-Reply-To: <594225@nixpkgs.nixlore.dev>
References: <594225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594225#issuecomment-7229680618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594225`
Commit: [`96702f86c66b492bbd745120f49f0e87927ce6a6`](https://github.com/NixOS/nixpkgs/commit/96702f86c66b492bbd745120f49f0e87927ce6a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96702f86c66b492bbd745120f49f0e87927ce6a6..pull/594225/head))
Merge: [`aa913c5fbb23b15e0b099e2ef86f601fad5916a2`](https://github.com/NixOS/nixpkgs/commit/aa913c5fbb23b15e0b099e2ef86f601fad5916a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077944123/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7f1cixb81x19vczrnwp4ib86k3fib1f-vscode-extension-grapecity-gc-excelviewer-4.2.67
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8idvzpixc0ggyyl4z6bbap9j7k3n5i6z-vscode-extension-grapecity-gc-excelviewer-4.2.67
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36cs7q4hccy1ajhp24aa7k2j60ncvmv1-vscode-extension-grapecity-gc-excelviewer-4.2.67
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.grapecity.gc-excelviewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.grapecity.gc-excelviewer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.grapecity.gc-excelviewer
