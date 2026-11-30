From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 35.0.3 -> 35.0.4
Date: Mon, 30 Nov 2026 04:42:44 +0000
Message-ID: <595339.c7269015830@nixpkgs.nixlore.dev>
In-Reply-To: <595339@nixpkgs.nixlore.dev>
References: <595339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595339#issuecomment-7269015830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595339`
Commit: [`54851f94b850a264fb670f7d93d64c4c00a174d6`](https://github.com/NixOS/nixpkgs/commit/54851f94b850a264fb670f7d93d64c4c00a174d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54851f94b850a264fb670f7d93d64c4c00a174d6..pull/595339/head))
Merge: [`07b8fa0a97012691543c73fad61255b3c866b72d`](https://github.com/NixOS/nixpkgs/commit/07b8fa0a97012691543c73fad61255b3c866b72d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353316287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlgln7p6n5wd4l22m51fjhmzwgbz3pzg-nextcloud-client-35.0.4 \
  /nix/store/jggxliajdnyjhbvr3h0sc7m0nivx54cc-nextcloud-client-35.0.4-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gdcg53j1i6iz0yvrrw6m6c1mk1hna6v8-nextcloud-client-35.0.4-dev \
  /nix/store/nqzxwbdb486kpknrjrm45ih5lmj11y0b-nextcloud-client-35.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nextcloud-client
