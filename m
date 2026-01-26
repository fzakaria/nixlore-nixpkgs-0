From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] bcachefs-tools: 1.33.2 -> 1.35.2
Date: Mon, 26 Jan 2026 06:05:54 +0000
Message-ID: <483883.r3704726559@nixpkgs.nixlore.dev>
In-Reply-To: <483883@nixpkgs.nixlore.dev>
References: <483883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483883#pullrequestreview-3704726559
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates `bcachefs-tools` to match newer backported kernel support by bumping the packaged upstream release.

**Changes:**
- Bump `bcachefs-tools` from `1.33.2` to `1.35.2`.
- Update the `fetchFromGitHub` source hash and `fetchCargoVendor` (`cargoDeps`) hash accordingly.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
