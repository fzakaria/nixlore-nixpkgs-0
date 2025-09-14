From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love2d: add Darwin platform support
Date: Sun, 14 Sep 2025 00:45:24 +0000
Message-ID: <442769.c3289021241@nixpkgs.nixlore.dev>
In-Reply-To: <442769@nixpkgs.nixlore.dev>
References: <442769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442769#issuecomment-3289021241
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442769`
Commit: [`c57207f571658ed8c80e1c740e3a2c86ca443964`](https://github.com/NixOS/nixpkgs/commit/c57207f571658ed8c80e1c740e3a2c86ca443964) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c57207f571658ed8c80e1c740e3a2c86ca443964..pull/442769/head))
Merge: [`56f9607a2f97b255e874f0cb3c4c969e5ff1bdee`](https://github.com/NixOS/nixpkgs/commit/56f9607a2f97b255e874f0cb3c4c969e5ff1bdee)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17703857642

---
### `x86_64-linux`

  :x: 1 package failed to build:

- balatro

  :white_check_mark: 10 packages built:

- hawkthorne-journey
- love (love_11)
- mari0
- olympus
- olympus-unwrapped
- sienna
- stone-kingdoms
- techmino
- vrrtest
- wireworld

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- hawkthorne-journey
- love (love_11)
- mari0
- sienna
- stone-kingdoms
- techmino
- vrrtest
- wireworld

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- hawkthorne-journey
- olympus-unwrapped
- techmino
- vrrtest
- wireworld

  :white_check_mark: 1 package built:

- love (love_11)

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- techmino

  :white_check_mark: 4 packages built:

- hawkthorne-journey
- love (love_11)
- vrrtest
- wireworld
