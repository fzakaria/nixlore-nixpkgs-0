From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.51.0 -> 2.51.1
Date: Fri, 17 Oct 2025 20:54:09 +0000
Message-ID: <452928.r3352047982@nixpkgs.nixlore.dev>
In-Reply-To: <452928@nixpkgs.nixlore.dev>
References: <452928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452928#pullrequestreview-3352047982
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thank you!

I've not tried building anything other than the source package, but the FOD source package downloads happily, and my CI tests for v2.51.1 passed successfully at https://github.com/me-and/nix-git-ci/actions/runs/18539568613.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452928 --package git.src`
Commit: `10abb1cf769e02094f1aabd72e571495b7552011`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git.src

Reviewed-by: me-and <me-and@users.noreply.github.com>
