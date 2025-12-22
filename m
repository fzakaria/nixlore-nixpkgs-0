From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: switch broken unmaintained razor grammar to newer version
Date: Mon, 22 Dec 2025 17:15:09 +0000
Message-ID: <472724.c3682984218@nixpkgs.nixlore.dev>
In-Reply-To: <472724@nixpkgs.nixlore.dev>
References: <472724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472724#issuecomment-3682984218
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the commit and title convention for this change should be something like `tree-sitter-grammars.tree-sitter-razor: switch and update to working grammar source` (note the `tree-sitter-grammars.tree-sitter-razor:` since this is changing a grammar source and not the tree-sitter package itself).

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472724`
Commit: `10cda0199d00f69beb813cacee05df75037fd84f`

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- diffsitter
- python312Packages.tree-sitter-grammars.tree-sitter-razor
- python312Packages.tree-sitter-grammars.tree-sitter-razor.dist
- python313Packages.tree-sitter-grammars.tree-sitter-razor
- python313Packages.tree-sitter-grammars.tree-sitter-razor.dist
- tree-sitter-grammars.tree-sitter-razor
