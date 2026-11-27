From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: 0.19.0 -> 0.19.2
Date: Fri, 27 Nov 2026 10:30:44 +0000
Message-ID: <593990.c7215971333@nixpkgs.nixlore.dev>
In-Reply-To: <593990@nixpkgs.nixlore.dev>
References: <593990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593990#issuecomment-7215971333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593990`
Commit: [`44aa7eb0400e18af1601dc1e9c6126aa3c8fae19`](https://github.com/NixOS/nixpkgs/commit/44aa7eb0400e18af1601dc1e9c6126aa3c8fae19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44aa7eb0400e18af1601dc1e9c6126aa3c8fae19..pull/593990/head))
Merge: [`0881c8f4e828114cf26e88fd7ec8fe201851db2f`](https://github.com/NixOS/nixpkgs/commit/0881c8f4e828114cf26e88fd7ec8fe201851db2f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980941998/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2gw6ddzavqviw7dn5haq6lbxhy6r697-moonshine-0.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fr6grfw8p6wa5vz5f8by81sc3i0lvc74-moonshine-0.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moonshine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moonshine
