From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plattenalbum: 2.7.0 -> 2.8.1
Date: Fri, 23 Oct 2026 11:07:28 +0000
Message-ID: <553271.c6363490044@nixpkgs.nixlore.dev>
In-Reply-To: <553271@nixpkgs.nixlore.dev>
References: <553271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553271#issuecomment-6363490044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553271`
Commit: [`9f15050d45ce45e8c9075d5891e02c326c15fc4a`](https://github.com/NixOS/nixpkgs/commit/9f15050d45ce45e8c9075d5891e02c326c15fc4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f15050d45ce45e8c9075d5891e02c326c15fc4a..pull/553271/head))
Merge: [`be6b3dbfd2184113e6e31fe12f6941f9d419b155`](https://github.com/NixOS/nixpkgs/commit/be6b3dbfd2184113e6e31fe12f6941f9d419b155)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39940529153/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1sinwaj5n721l0yiwf7yhjrr8pv59v6-plattenalbum-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1nd90va9fb8fa5dhr44rclb0qdi0di44-plattenalbum-2.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plattenalbum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plattenalbum

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
