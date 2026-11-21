From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon-ros-domain-id-coordinator: 0.2.4 -> 0.2.5
Date: Sat, 21 Nov 2026 23:17:01 +0000
Message-ID: <591164.c7070769478@nixpkgs.nixlore.dev>
In-Reply-To: <591164@nixpkgs.nixlore.dev>
References: <591164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591164#issuecomment-7070769478
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591164`
Commit: [`1f1befe982adaebda7107f3912dc3029fdc9679c`](https://github.com/NixOS/nixpkgs/commit/1f1befe982adaebda7107f3912dc3029fdc9679c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f1befe982adaebda7107f3912dc3029fdc9679c..pull/591164/head))
Merge: [`03a9b9da9d1271a094c7179e7df16a9ab5afbc4d`](https://github.com/NixOS/nixpkgs/commit/03a9b9da9d1271a094c7179e7df16a9ab5afbc4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960265174/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4bfl7z71bfvp4vp414rvpqc29dj610xl-python3.14-colcon-ros-domain-id-coordinator-0.2.5 \
  /nix/store/wz4s8dwbqbqhzbpgxly2jk9zjhvdd54f-python3.13-colcon-ros-domain-id-coordinator-0.2.5-dist \
  /nix/store/746n2y4vhp01q1fwmnrkix7vk0367r3v-python3.14-colcon-ros-domain-id-coordinator-0.2.5-dist \
  /nix/store/ix515x1i368z5whfifxsbqvhl4d2r92v-python3.13-colcon-ros-domain-id-coordinator-0.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h1dpp98pg5cqz7ql8f6wk9czzyi7hcj-python3.14-colcon-ros-domain-id-coordinator-0.2.5 \
  /nix/store/xq0pb715r6iq7n80lg993fgb28g1r1vh-python3.14-colcon-ros-domain-id-coordinator-0.2.5-dist \
  /nix/store/j2kps7rfbyqhnlhmsqi2lcacn3xshlf1-python3.13-colcon-ros-domain-id-coordinator-0.2.5-dist \
  /nix/store/ca6hkc4iyli9by2vcgd1pvagml252pi7-python3.13-colcon-ros-domain-id-coordinator-0.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xqx6w373v5kgnbv7anlfakjvv74wqyb-python3.13-colcon-ros-domain-id-coordinator-0.2.5 \
  /nix/store/2aid2k64pj3b9fw6vjlwni3q8cgldnns-python3.13-colcon-ros-domain-id-coordinator-0.2.5-dist \
  /nix/store/3hd1p2cmri5w403sb7p08y1nwzr5p558-python3.14-colcon-ros-domain-id-coordinator-0.2.5 \
  /nix/store/xwzjr6rigqlqv5h4jcvc494kj4yy3hhn-python3.14-colcon-ros-domain-id-coordinator-0.2.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator
