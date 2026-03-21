From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: 0.5.2 -> 0.5.3
Date: Sat, 21 Mar 2026 14:39:24 +0000
Message-ID: <501958.r3986101296@nixpkgs.nixlore.dev>
In-Reply-To: <501958@nixpkgs.nixlore.dev>
References: <501958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501958#pullrequestreview-3986101296
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `sail` Rust package to the latest upstream release (v0.5.3), aligning the derivation with the new source and vendored dependency set.

**Changes:**
- Bump `sail` version from `0.5.2` to `0.5.3`.
- Update `src` fetch hash for the v0.5.3 tag.
- Update `cargoHash` to match the new Cargo dependency closure.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
