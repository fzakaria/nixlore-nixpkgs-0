From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerogramme: 0.5.1 -> 0.6.0
Date: Mon, 16 Nov 2026 21:13:12 +0000
Message-ID: <589149.c6929519802@nixpkgs.nixlore.dev>
In-Reply-To: <589149@nixpkgs.nixlore.dev>
References: <589149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589149#issuecomment-6929519802
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589149`
Commit: [`b309b4296d17c682153ed473d0ad864acf8e4f40`](https://github.com/NixOS/nixpkgs/commit/b309b4296d17c682153ed473d0ad864acf8e4f40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b309b4296d17c682153ed473d0ad864acf8e4f40..pull/589149/head))
Merge: [`824cc54961bfb9f549924ba28c1423e7710a611b`](https://github.com/NixOS/nixpkgs/commit/824cc54961bfb9f549924ba28c1423e7710a611b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43955046996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9y02n1qfc1k0kc7g5bvmw99wnyyiwxj5-aerogramme-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6970w8akgyas610ijar9j8sn55kxpniy-aerogramme-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aerogramme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aerogramme
