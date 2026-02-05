From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] claude-code: 2.0.50 -> 2.1.25
Date: Thu, 05 Feb 2026 16:43:10 +0000
Message-ID: <487336.c3854852389@nixpkgs.nixlore.dev>
In-Reply-To: <487336@nixpkgs.nixlore.dev>
References: <487336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487336#issuecomment-3854852389
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT:** failed with hash mismatch, the original PR #485358 had `sha256-QH117ZS1pJgqTorGgn/YY/oU0X2/b033dOqRcU+oR5M=`, but build got `sha256-KjkwJxukIHvsChuxL8GKdnfDsd70CPEG2MxXHiWJxqw=`. Updated the hash and re-pushed changes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487336`
Commit: `026a619d0aabdaab18306839d18d34c3ede89bac`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- claude-code

  :white_check_mark: 1 package built:

- vscode-extensions.anthropic.claude-code
