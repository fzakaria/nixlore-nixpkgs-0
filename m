From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.28.10 -> 0.28.11
Date: Fri, 20 Nov 2026 20:28:20 +0000
Message-ID: <590936.c7049866685@nixpkgs.nixlore.dev>
In-Reply-To: <590936@nixpkgs.nixlore.dev>
References: <590936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590936#issuecomment-7049866685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590936`
Commit: [`b2ccaefc62f81b0ffa6ceb46398e074de6832ca3`](https://github.com/NixOS/nixpkgs/commit/b2ccaefc62f81b0ffa6ceb46398e074de6832ca3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2ccaefc62f81b0ffa6ceb46398e074de6832ca3..pull/590936/head))
Merge: [`335a902815baf02697b59070142bcba64acd66e8`](https://github.com/NixOS/nixpkgs/commit/335a902815baf02697b59070142bcba64acd66e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811095846/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aa5qbmxi780qlsasga0xqb5vr2k39qdj-flannel-0.28.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2qgjfgxdm74d90yczlfmifrfrvickfp-flannel-0.28.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flannel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flannel
