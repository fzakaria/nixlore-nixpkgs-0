From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: 2.7.6 -> 2.7.7
Date: Wed, 21 Oct 2026 07:05:51 +0000
Message-ID: <570592.c6310175769@nixpkgs.nixlore.dev>
In-Reply-To: <570592@nixpkgs.nixlore.dev>
References: <570592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570592#issuecomment-6310175769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570592`
Commit: [`0d8beb05c0ca905d2950542d11240cedd4d74915`](https://github.com/NixOS/nixpkgs/commit/0d8beb05c0ca905d2950542d11240cedd4d74915) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d8beb05c0ca905d2950542d11240cedd4d74915..pull/570592/head))
Merge: [`4a971c94f6342860b7a41d3bcab9fa8c27f74325`](https://github.com/NixOS/nixpkgs/commit/4a971c94f6342860b7a41d3bcab9fa8c27f74325)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39559181291/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4dsw98wxh3d46s2chzisd9pdra09j44v-amazon-ec2-net-utils-2.7.7-man \
  /nix/store/3vpqify094mw38fvvm4nacjdy3cq2ljk-amazon-ec2-net-utils-2.7.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wh1ywgbi61cjjw1lnn55qn7mkhz40xhb-amazon-ec2-net-utils-2.7.7 \
  /nix/store/g04f78dmkxx8bd1l1r6ijdniv2f6wg36-amazon-ec2-net-utils-2.7.7-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amazon-ec2-net-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amazon-ec2-net-utils

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
