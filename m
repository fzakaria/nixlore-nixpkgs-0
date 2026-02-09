From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: 5.3.7 -> 6.4.1
Date: Mon, 09 Feb 2026 08:55:27 +0000
Message-ID: <488653.r3771985766@nixpkgs.nixlore.dev>
In-Reply-To: <488653@nixpkgs.nixlore.dev>
References: <488653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488653#pullrequestreview-3771985766
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nix derivation for the macOS Bartender app to the latest upstream release, keeping the fetch URL pattern and updateScript aligned with the major-version-based distribution scheme used by this package.

**Changes:**
- Bump `bartender` from `5.3.7` to `6.3.1`.
- Update the `fetchurl` source hash to match the new upstream DMG.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
