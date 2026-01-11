From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Sun, 11 Jan 2026 06:03:34 +0000
Message-ID: <478934.r3647440416@nixpkgs.nixlore.dev>
In-Reply-To: <478934@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#pullrequestreview-3647440416
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new package `better-adb-sync` version 1.4.0 to nixpkgs, which is an rsync-like tool for synchronizing files between a computer and an Android device via ADB (Android Debug Bridge).

**Changes:**
- Added new package definition for better-adb-sync at version 1.4.0
- Configured the package to use setuptools build system
- Ensured adb binary from android-tools is available in PATH via wrapper

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
