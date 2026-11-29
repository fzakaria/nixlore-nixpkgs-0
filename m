From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: 0.17.0 -> 0.20.0
Date: Sun, 29 Nov 2026 09:56:54 +0000
Message-ID: <594939.c7254104354@nixpkgs.nixlore.dev>
In-Reply-To: <594939@nixpkgs.nixlore.dev>
References: <594939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594939#issuecomment-7254104354
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594939`
Commit: [`7fc256d81580305570c03d362575c7d73e0b1218`](https://github.com/NixOS/nixpkgs/commit/7fc256d81580305570c03d362575c7d73e0b1218) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fc256d81580305570c03d362575c7d73e0b1218..pull/594939/head))
Merge: [`c05e33a1d18171b1aeb0249672dd91e8e57a5e58`](https://github.com/NixOS/nixpkgs/commit/c05e33a1d18171b1aeb0249672dd91e8e57a5e58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249422830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il67nmyp13afssppkl3amynnwic0r6zg-dnote-0.18.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vl8hf5igqnr544ykdw4rrpn737cynlz-dnote-0.18.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dnote

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dnote
