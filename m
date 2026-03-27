From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashell: 0.7.0 -> 0.8.0
Date: Fri, 27 Mar 2026 17:59:05 +0000
Message-ID: <504175.r4022794321@nixpkgs.nixlore.dev>
In-Reply-To: <504175@nixpkgs.nixlore.dev>
References: <504175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504175#pullrequestreview-4022794321
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `ashell` package to the latest upstream release (0.8.0), aligning the derivation with the new source tag and vendored Cargo dependencies.

**Changes:**
- Bump `ashell` version from `0.7.0` to `0.8.0`.
- Update `fetchFromGitHub` source hash for the new tag.
- Update `cargoHash` to match the new dependency lock/vendor set.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
