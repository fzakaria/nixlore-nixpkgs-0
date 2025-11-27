From: "nusendra" <nusendra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmdman: init at 0.1.0
Date: Thu, 27 Nov 2025 05:54:43 +0000
Message-ID: <465505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465505
X-GitHub-Login: nusendra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds cmdman, a CLI tool to save, manage, and execute custom commands with named aliases.

## Things done
Features:
  - Save commands with short names for quick access
  - Execute commands with confirmation
  - JSON-based storage in ~/.config/cmdman/
  - Full terminal control for interactive commands like SSH

  Homepage: https://github.com/nusendra/cmdman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465505
base-commit: 3008387c34cc7206a731cf23d64f9e7d03a24d88
