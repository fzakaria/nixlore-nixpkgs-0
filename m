From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt: sha256 -> hash for fetchFromGitHub
Date: Sat, 17 Oct 2026 11:36:26 +0000
Message-ID: <575090.c6233421684@nixpkgs.nixlore.dev>
In-Reply-To: <575090@nixpkgs.nixlore.dev>
References: <575090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575090#issuecomment-6233421684
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575090`
Commit: `c620ad06dd6db93318b50ab1f93a68e53cf74e0c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.testers.runCommand.bork

  :white_check_mark: 10 packages built:

- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
