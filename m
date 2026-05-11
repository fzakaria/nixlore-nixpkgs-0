From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2pdf: 0.8.2 -> 0.8.3
Date: Mon, 11 May 2026 06:35:24 +0000
Message-ID: <518667.r4261184442@nixpkgs.nixlore.dev>
In-Reply-To: <518667@nixpkgs.nixlore.dev>
References: <518667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518667#pullrequestreview-4261184442
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll add `versionCheckHook` in separate PR:
https://github.com/ilaborie/html2pdf/commit/4886ded651458f8331898e81ed5ce5f2a94f957f

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518667`
Commit: `dbd7dfe1e1f3ea473d379b094b4640ce2d3b1fc2`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- html2pdf

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- html2pdf

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- html2pdf

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- html2pdf

Reviewed-by: kachick <kachick@users.noreply.github.com>
