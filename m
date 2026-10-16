From: "user" <17591696+sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode-vim: init at 2.1.4-ocv.4.15
Date: Fri, 16 Oct 2026 19:21:20 +0000
Message-ID: <574945.patch.5726eeaca94f@nixpkgs.nixlore.dev>
In-Reply-To: <574945@nixpkgs.nixlore.dev>
References: <574945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574945/commits/5726eeaca94faa5429668d15b5a70d14a8f41055
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the modal, Vim-inspired OpenCode fork from source with ocv and
opencode aliases, shell completions, schemas, and focused CLI checks.
Disable automatic and explicit self-updates in favor of Nix.

Use the OpenCode v2 port, currently published as a beta/prerelease:
https://github.com/leohenon/opencode-vim/releases/tag/v2.1.4-ocv.4.15

Assisted-by: OpenCode (gpt-6.1-sol)
---
[nixlore: this commit changes 54196 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/5726eeaca94faa5429668d15b5a70d14a8f41055.patch
