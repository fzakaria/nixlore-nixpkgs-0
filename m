From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 7.1.4 -> 7.1.5
Date: Sun, 29 Nov 2026 23:48:35 +0000
Message-ID: <595208.c7264742674@nixpkgs.nixlore.dev>
In-Reply-To: <595208@nixpkgs.nixlore.dev>
References: <595208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595208#issuecomment-7264742674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595208`
Commit: [`14855b4f1a65217be0dc36169c9f6f7d236a3fa1`](https://github.com/NixOS/nixpkgs/commit/14855b4f1a65217be0dc36169c9f6f7d236a3fa1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14855b4f1a65217be0dc36169c9f6f7d236a3fa1..pull/595208/head))
Merge: [`9f1aaaba57e665e8105c24e392fbe50535037001`](https://github.com/NixOS/nixpkgs/commit/9f1aaaba57e665e8105c24e392fbe50535037001)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325132073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ai1cfyprbx18l5r03rya36gy21alrsh9-simplex-chat-desktop-7.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkxhamygqnvz21pzfmv3ch5v952ybcgr-simplex-chat-desktop-7.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplex-chat-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplex-chat-desktop
