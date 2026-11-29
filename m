From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: 2.5.7 -> 2.5.10
Date: Sun, 29 Nov 2026 00:01:25 +0000
Message-ID: <594741.c7247819129@nixpkgs.nixlore.dev>
In-Reply-To: <594741@nixpkgs.nixlore.dev>
References: <594741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594741#issuecomment-7247819129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594741`
Commit: [`45f215bb7812a53a196384c338d8f0d35ce1e16b`](https://github.com/NixOS/nixpkgs/commit/45f215bb7812a53a196384c338d8f0d35ce1e16b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45f215bb7812a53a196384c338d8f0d35ce1e16b..pull/594741/head))
Merge: [`17351b9a64e90bb0b4440c1749497e64516df07b`](https://github.com/NixOS/nixpkgs/commit/17351b9a64e90bb0b4440c1749497e64516df07b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204195216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yinj14yqg20xhk9rj6l2pqvpsp52ihlx-gefyra-2.5.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6nnq9c90xc2xg7icjz9bl7d6qskrk09-gefyra-2.5.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gefyra

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gefyra
