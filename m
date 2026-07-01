From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squix: 0.4.0-beta -> 0.5.0-beta
Date: Wed, 01 Jul 2026 13:27:26 +0000
Message-ID: <537422.r4609438431@nixpkgs.nixlore.dev>
In-Reply-To: <537422@nixpkgs.nixlore.dev>
References: <537422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537422#pullrequestreview-4609438431
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs packaging for `squix` to the next beta release, aligning the packaged source and Go vendored dependencies with the upstream `v0.5.0-beta` tag.

**Changes:**
- Bump `squix` version from `0.4.0-beta` to `0.5.0-beta`.
- Update `fetchFromGitHub` source hash for the new tag.
- Update `vendorHash` to match the new Go module dependency set.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
