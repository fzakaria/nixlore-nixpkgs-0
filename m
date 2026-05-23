From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: 0.6.1 -> 0.6.3
Date: Sat, 23 May 2026 13:29:18 +0000
Message-ID: <523356.r4350791292@nixpkgs.nixlore.dev>
In-Reply-To: <523356@nixpkgs.nixlore.dev>
References: <523356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523356#pullrequestreview-4350791292
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `sail` package to the latest upstream patch release (0.6.3), aligning the packaged source and Cargo dependency lock with the new tag.

**Changes:**
- Bumped `sail` version from `0.6.1` to `0.6.3`.
- Updated `fetchFromGitHub` source hash for the new release tag.
- Updated `cargoHash` to match the new vendored Rust dependencies.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
