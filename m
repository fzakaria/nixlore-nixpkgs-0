From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramalama: add smoke tests for supported backends; make mlx-lm dependency darwin only
Date: Wed, 26 Aug 2026 23:37:32 +0000
Message-ID: <534507.c5432367501@nixpkgs.nixlore.dev>
In-Reply-To: <534507@nixpkgs.nixlore.dev>
References: <534507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534507#issuecomment-5432367501
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534507 --include-pr 555928 --tests`
Commit: `21e945d62794e358ef9ab04897bb98b0d78c254d`

---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- ramalama.tests.nocontainer
- ramalama.tests.podman
- ramalama.tests.withoutPodman

  :white_check_mark: 1 package built:

- ramalama
