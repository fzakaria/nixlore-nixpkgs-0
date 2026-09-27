From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.22.0 -> 0.25.0
Date: Sun, 27 Sep 2026 21:35:44 +0000
Message-ID: <567640.c5860035679@nixpkgs.nixlore.dev>
In-Reply-To: <567640@nixpkgs.nixlore.dev>
References: <567640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567640#issuecomment-5860035679
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567640 --tests`
Commit: `bfc0e2f8edf48a701ff05e4ac29dcad750081f05`

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ramalama.tests.podman

  :white_check_mark: 2 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama

---
### `aarch64-darwin`

  :white_check_mark: 4 tests built:

- ramalama.tests.mlx
- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama
