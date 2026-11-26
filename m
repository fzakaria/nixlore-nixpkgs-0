From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: 1.0.7 -> 1.0.8
Date: Thu, 26 Nov 2026 01:35:01 +0000
Message-ID: <593078.c7179917634@nixpkgs.nixlore.dev>
In-Reply-To: <593078@nixpkgs.nixlore.dev>
References: <593078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593078#issuecomment-7179917634
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593078`
Commit: [`d8ce6f54b4d4e560d92561552412cbad99ad85d5`](https://github.com/NixOS/nixpkgs/commit/d8ce6f54b4d4e560d92561552412cbad99ad85d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8ce6f54b4d4e560d92561552412cbad99ad85d5..pull/593078/head))
Merge: [`844751a31b831039da19d25c48af4b4322d330df`](https://github.com/NixOS/nixpkgs/commit/844751a31b831039da19d25c48af4b4322d330df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45736489072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fznw5i92cgnlayqid6x76zb9q32jfyk0-zapret2-1.0.8-doc \
  /nix/store/b7amhx9j38y0y0axkgwcbrkfxsc580jn-zapret2-1.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3sq3wla6m3s9yzcngh6az2g8gbgnp9k-zapret2-1.0.8 \
  /nix/store/g1s4k1az55aiz7m7q62b4jw40rry75wp-zapret2-1.0.8-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zapret2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zapret2
