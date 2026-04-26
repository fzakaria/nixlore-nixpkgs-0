From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: 1.1.1 -> 1.2.0
Date: Sun, 26 Apr 2026 04:19:42 +0000
Message-ID: <513579.r4176515974@nixpkgs.nixlore.dev>
In-Reply-To: <513579@nixpkgs.nixlore.dev>
References: <513579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513579#pullrequestreview-4176515974
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates `ananicy-cpp` in nixpkgs from 1.1.1 to 1.2.0 and removes temporary downstream patches that are presumably included upstream in the new release.

**Changes:**
- Bump `ananicy-cpp` version to `1.2.0` and update the source hash.
- Drop multiple `fetchpatch`-based hotfixes and the now-unneeded `fetchpatch` input.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
