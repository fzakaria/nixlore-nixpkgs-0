From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix on darwin
Date: Thu, 19 Mar 2026 05:54:55 +0000
Message-ID: <501223.c4087997742@nixpkgs.nixlore.dev>
In-Reply-To: <501223@nixpkgs.nixlore.dev>
References: <501223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501223#issuecomment-4087997742
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501223`
Commit: [`b1b5c88cd83945b80d54fc8ba4e6245d8f192ecb`](https://github.com/NixOS/nixpkgs/commit/b1b5c88cd83945b80d54fc8ba4e6245d8f192ecb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1b5c88cd83945b80d54fc8ba4e6245d8f192ecb..pull/501223/head))
Merge: [`5a919806f350faebee401d54785e1e8d31ecfffc`](https://github.com/NixOS/nixpkgs/commit/5a919806f350faebee401d54785e1e8d31ecfffc)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/23281621208

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- balatro
- honey-home

  :white_check_mark: 13 packages built:

- _90secondportraits
- hawkthorne-journey
- love (love_11)
- mari0
- mrrescue
- olympus
- olympus-unwrapped
- orthorobot
- sienna
- stone-kingdoms
- techmino
- vrrtest
- wireworld

---
### `aarch64-linux`

  :x: 1 package failed to build:

- honey-home

  :white_check_mark: 11 packages built:

- _90secondportraits
- hawkthorne-journey
- love (love_11)
- mari0
- mrrescue
- orthorobot
- sienna
- stone-kingdoms
- techmino
- vrrtest
- wireworld

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- honey-home
- techmino

  :white_check_mark: 5 packages built:

- hawkthorne-journey
- love (love_11)
- olympus-unwrapped
- vrrtest
- wireworld

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- honey-home
- techmino

  :white_check_mark: 4 packages built:

- hawkthorne-journey
- love (love_11)
- vrrtest
- wireworld
