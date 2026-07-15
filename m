From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smux: 0.4.0 -> 0.6.0
Date: Wed, 15 Jul 2026 14:47:17 +0000
Message-ID: <542258.r4705250507@nixpkgs.nixlore.dev>
In-Reply-To: <542258@nixpkgs.nixlore.dev>
References: <542258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542258#pullrequestreview-4705250507
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR bumps the `smux` package in nixpkgs to the upstream `v0.5.0` release by updating the version and fixed-output hashes, keeping the existing packaging logic intact.

**Changes:**
- Update `smux` version from `0.4.0` to `0.5.0`.
- Refresh `fetchFromGitHub` source hash for the new tag.
- Refresh `cargoHash` for the updated Rust dependency closure.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
