From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate-to-uv: 0.11.1 -> 0.12.0
Date: Thu, 16 Apr 2026 06:53:38 +0000
Message-ID: <510496.r4118840328@nixpkgs.nixlore.dev>
In-Reply-To: <510496@nixpkgs.nixlore.dev>
References: <510496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510496#pullrequestreview-4118840328
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nix expression for `migrate-to-uv` to follow an upstream repository ownership move (and related metadata updates).

**Changes:**
- Switch `fetchFromGitHub.owner` to `osprey-oss` and update source/cargo vendor hashes.
- Bump `migrate-to-uv` from `0.11.1` to `0.12.0`.
- Update `meta.homepage` and `meta.changelog` to the new upstream URLs.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
