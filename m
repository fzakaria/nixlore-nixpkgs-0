From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode-remote.remote-containers: 0.469.0 -> 0.486.0
Date: Mon, 30 Nov 2026 09:23:13 +0000
Message-ID: <595387.c7274136463@nixpkgs.nixlore.dev>
In-Reply-To: <595387@nixpkgs.nixlore.dev>
References: <595387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595387#issuecomment-7274136463
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130092313.GU9x4ehIaawtLJoa5PtjAEM1xgg_pcT1qIH02GOhGxE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595387`
Commit: [`588a680e7085499e038aa83d24efe7663fe772b3`](https://github.com/NixOS/nixpkgs/commit/588a680e7085499e038aa83d24efe7663fe772b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/588a680e7085499e038aa83d24efe7663fe772b3..pull/595387/head))
Merge: [`4b06a04e8fd731a572fa631a8d8e4f3d686de0ac`](https://github.com/NixOS/nixpkgs/commit/4b06a04e8fd731a572fa631a8d8e4f3d686de0ac)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46388731513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i45398r3sk9w5gkz0zi87j2mnq8qp7i7-vscode-extension-ms-vscode-remote-remote-containers-0.481.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6fg5927dlr1gj37kc3l43aaayw6fnfdk-vscode-extension-ms-vscode-remote-remote-containers-0.481.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwhphagbjj5xinrwwmknayrbhs2gm7b7-vscode-extension-ms-vscode-remote-remote-containers-0.481.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-containers

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-containers

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-vscode-remote.remote-containers
