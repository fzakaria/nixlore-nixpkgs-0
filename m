From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: 5.2.0 -> 5.2.1
Date: Fri, 27 Nov 2026 10:17:25 +0000
Message-ID: <593999.c7215704637@nixpkgs.nixlore.dev>
In-Reply-To: <593999@nixpkgs.nixlore.dev>
References: <593999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593999#issuecomment-7215704637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593999`
Commit: [`54b5bd14ff04a5ae038caa72a90df4f80fd474c0`](https://github.com/NixOS/nixpkgs/commit/54b5bd14ff04a5ae038caa72a90df4f80fd474c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54b5bd14ff04a5ae038caa72a90df4f80fd474c0..pull/593999/head))
Merge: [`626bf88a43109d64bd8d16337b3a39acbddef6af`](https://github.com/NixOS/nixpkgs/commit/626bf88a43109d64bd8d16337b3a39acbddef6af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980506129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0bna4hg33knbz1nzkg564cgpwcngpwk3-emote-5.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4c8dvpfyzmzmp70lcmakr107y51nsq2b-emote-5.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emote
