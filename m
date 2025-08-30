From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rubicon-objc: 0.5.1 -> 0.5.2, fix build
Date: Sat, 30 Aug 2025 02:07:41 +0000
Message-ID: <438468.c3238861534@nixpkgs.nixlore.dev>
In-Reply-To: <438468@nixpkgs.nixlore.dev>
References: <438468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438468#issuecomment-3238861534
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438468`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- owocr

  :x: 6 packages failed to build:

- aw-notify
- maestral (python313Packages.maestral)
- python312Packages.wgpu-py <https://gist.github.com/natsukium/86ab0be278c6944c7aee3dd1b479b97d>
- python313Packages.desktop-notifier
- python313Packages.rubicon-objc <https://gist.github.com/natsukium/18af74788b09049d79e8be476b193633>
- python313Packages.wgpu-py

  :white_check_mark: 4 packages built:

- nixpkgs-manual
- python312Packages.desktop-notifier
- python312Packages.maestral
- python312Packages.rubicon-objc

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- owocr

  :x: 3 packages failed to build:

- aw-notify <https://gist.github.com/natsukium/ffd20c336e2afd0d98a699f82cab137e>
- python312Packages.wgpu-py <https://gist.github.com/natsukium/9799f04a472e0da9e904c3b8d470a80e>
- python313Packages.wgpu-py <https://gist.github.com/natsukium/1aebe910a84fa269cd79e5513310d63f>

  :white_check_mark: 7 packages built:

- maestral (python313Packages.maestral)
- nixpkgs-manual
- python312Packages.desktop-notifier
- python312Packages.maestral
- python312Packages.rubicon-objc
- python313Packages.desktop-notifier
- python313Packages.rubicon-objc
