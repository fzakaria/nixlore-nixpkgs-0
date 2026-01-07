From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charles5: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 04:53:12 +0000
Message-ID: <477629.r3633340363@nixpkgs.nixlore.dev>
In-Reply-To: <477629@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629#pullrequestreview-3633340363
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the Charles proxy application from version 5.0 to 5.0.3 and adds an automatic update script for easier maintenance.

**Key changes:**
- Version bump from 5.0 to 5.0.3 with updated hash
- Addition of `passthru.updateScript` that automatically fetches the latest version from the Charles website

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
