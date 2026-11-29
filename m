From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img4tool: 227 -> 229
Date: Sun, 29 Nov 2026 00:03:03 +0000
Message-ID: <594736.c7247838668@nixpkgs.nixlore.dev>
In-Reply-To: <594736@nixpkgs.nixlore.dev>
References: <594736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594736#issuecomment-7247838668
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594736`
Commit: [`105b1133441580da8624d8a1526c3858ef728725`](https://github.com/NixOS/nixpkgs/commit/105b1133441580da8624d8a1526c3858ef728725) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/105b1133441580da8624d8a1526c3858ef728725..pull/594736/head))
Merge: [`e8d67bbc4f1fb17b30565f6964723be8e3e8de87`](https://github.com/NixOS/nixpkgs/commit/e8d67bbc4f1fb17b30565f6964723be8e3e8de87)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204310642/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7j6j7125qk4qnvqgk8z91nc03spid64-img4tool-229
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/45mfmkj61mylbqb10aqprhdg6p355nck-img4tool-229
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- img4tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- img4tool
