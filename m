From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.108.2 -> 1.109.0
Date: Thu, 05 Feb 2026 21:49:25 +0000
Message-ID: <487434.r3759642396@nixpkgs.nixlore.dev>
In-Reply-To: <487434@nixpkgs.nixlore.dev>
References: <487434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487434#pullrequestreview-3759642396
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates Visual Studio Code from version 1.108.2 to 1.109.0, following the standard update process for this package in nixpkgs. The update includes refreshed package hashes for all supported platforms and the corresponding vscode-server component required for Remote SSH functionality.

**Changes:**
- Updated VSCode version from 1.108.2 to 1.109.0
- Updated git revision (commit hash) to match the new release
- Updated package hashes for all 5 supported platforms (x86_64-linux, x86_64-darwin, aarch64-linux, aarch64-darwin, armv7l-linux)
- Updated vscode-server hash for Remote SSH test compatibility

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
