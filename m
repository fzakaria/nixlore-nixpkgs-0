From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.0.1 -> 2.0.2
Date: Sat, 25 Apr 2026 01:26:36 +0000
Message-ID: <513247.r4174394166@nixpkgs.nixlore.dev>
In-Reply-To: <513247@nixpkgs.nixlore.dev>
References: <513247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513247#pullrequestreview-4174394166
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `fscan` Go package to the upstream `v2.0.2` release, aligning the fetch revision format with the upstream tag naming.

**Changes:**
- Bump `fscan` from `2.0.1` to `2.0.2`.
- Adjust `fetchFromGitHub.rev` to use the `v${version}` tag format.
- Update `src` hash and `vendorHash` for the new release.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
