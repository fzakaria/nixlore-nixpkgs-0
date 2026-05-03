From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.2 -> 2.1.2
Date: Sun, 03 May 2026 00:24:13 +0000
Message-ID: <516001.r4215676199@nixpkgs.nixlore.dev>
In-Reply-To: <516001@nixpkgs.nixlore.dev>
References: <516001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516001#pullrequestreview-4215676199
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the `fscan` Nix package to the upstream `v2.1.2` release by bumping the version and refreshes fixed-output hashes accordingly.

**Changes:**
- Bumped `fscan` from `2.0.2` to `2.1.2`.
- Updated `src.hash` and `vendorHash` for the new upstream/tag.
- Explicitly set `subPackages = [ "." ];`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
