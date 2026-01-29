From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Crush: Bump 0.22.1 -> 0.36.0 & add me as maintainer
Date: Thu, 29 Jan 2026 16:31:58 +0000
Message-ID: <485084.r3723800532@nixpkgs.nixlore.dev>
In-Reply-To: <485084@nixpkgs.nixlore.dev>
References: <485084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485084#pullrequestreview-3723800532
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `crush` package to a newer upstream release and adds an additional maintainer in `meta.maintainers`.

**Changes:**
- Bump `crush` from `0.22.1` to `0.36.0`, updating the `src.hash` and `vendorHash` to match the new upstream release.
- Keep `meta` in sync with the new version (changelog URL based on `finalAttrs.version`) and add `malik` to `meta.maintainers`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
