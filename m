From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 2.0.5 -> 2.1.0
Date: Fri, 05 Jun 2026 23:12:48 +0000
Message-ID: <528619.r4440373530@nixpkgs.nixlore.dev>
In-Reply-To: <528619@nixpkgs.nixlore.dev>
References: <528619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528619#pullrequestreview-4440373530
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nix package for `hyfetch` to the latest release and adjusts the update automation configuration.

**Changes:**
- Bump `hyfetch` from `2.0.5` to `2.1.0` (including `src` hash and `cargoHash` updates).
- Customize `passthru.updateScript` with a version regex filter.
- Add a new maintainer entry.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
