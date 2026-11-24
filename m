From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkd3d: 2.1 -> 2.2
Date: Tue, 24 Nov 2026 04:22:35 +0000
Message-ID: <592362.c7121960919@nixpkgs.nixlore.dev>
In-Reply-To: <592362@nixpkgs.nixlore.dev>
References: <592362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592362#issuecomment-7121960919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592362`
Commit: [`3b2d427b1aae20bc158864e7f2170064a5f8071a`](https://github.com/NixOS/nixpkgs/commit/3b2d427b1aae20bc158864e7f2170064a5f8071a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b2d427b1aae20bc158864e7f2170064a5f8071a..pull/592362/head))
Merge: [`be82e630702861305bccb061ed5a381c00de0b17`](https://github.com/NixOS/nixpkgs/commit/be82e630702861305bccb061ed5a381c00de0b17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325632430/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rc20ijnq6qk4si68wrca5hhrjnd0xs6m-vkd3d-2.2-dev \
  /nix/store/l24x4cxyidg1h4vrr2v9540fhifvz6j8-vkd3d-2.2 \
  /nix/store/kfdjakad57pcnk6d6mska32wns3s5s1v-vkd3d-2.2-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vkd3d
