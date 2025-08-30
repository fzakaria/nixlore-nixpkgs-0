From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.truststore: 0.10.1 -> 0.10.4
Date: Sat, 30 Aug 2025 08:45:19 +0000
Message-ID: <435001.c3239109210@nixpkgs.nixlore.dev>
In-Reply-To: <435001@nixpkgs.nixlore.dev>
References: <435001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435001#issuecomment-3239109210
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435001`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ggshield
- gns3-server <https://gist.github.com/natsukium/c824e9fe8a272279cf48564e223b0d7d>
- instawow
- python312Packages.conda <https://gist.github.com/natsukium/bcd143930be4875eb94cd1ed1b0a982a>
- python313Packages.conda <https://gist.github.com/natsukium/ec1293a697fd54ebc554dc312476ef68>

  :white_check_mark: 13 packages built:

- cloudflare-dyndns
- game-rs
- gcalcli
- gns3-gui
- heroic
- heroic-unwrapped
- nero-umu
- nixpkgs-manual
- pdm
- python312Packages.truststore
- python313Packages.truststore
- umu-launcher
- umu-launcher-unwrapped

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- game-rs
- umu-launcher

  :x: 5 packages failed to build:

- ggshield <https://gist.github.com/natsukium/c33f2db55d84812e87041e8f106c22f0>
- gns3-server <https://gist.github.com/natsukium/2466988f98362109ecdc037f107aabb2>
- instawow
- python312Packages.conda <https://gist.github.com/natsukium/9d186b38d86321c7109095c66984f709>
- python313Packages.conda <https://gist.github.com/natsukium/8439ba919b91a6476f0701d7d4b1af5a>

  :white_check_mark: 8 packages built:

- cloudflare-dyndns
- gcalcli
- gns3-gui
- nixpkgs-manual
- pdm
- python312Packages.truststore
- python313Packages.truststore
- umu-launcher-unwrapped

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- ggshield
- instawow
- python312Packages.conda <https://gist.github.com/natsukium/274507d1325a7cafb01b8308feed1429>
- python313Packages.conda <https://gist.github.com/natsukium/8d441739f17a3a5f28c4da22ff0664cf>

  :white_check_mark: 6 packages built:

- cloudflare-dyndns
- gcalcli
- nixpkgs-manual
- pdm
- python312Packages.truststore
- python313Packages.truststore

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- ggshield <https://gist.github.com/natsukium/406440d2583fb874caec27b3f364dfbe>
- instawow
- python312Packages.conda <https://gist.github.com/natsukium/c07522d796436beb41c7f6f2855bd2fb>
- python313Packages.conda <https://gist.github.com/natsukium/39068511eca36638ac134f7aba80d590>

  :white_check_mark: 6 packages built:

- cloudflare-dyndns
- gcalcli
- nixpkgs-manual
- pdm
- python312Packages.truststore
- python313Packages.truststore
