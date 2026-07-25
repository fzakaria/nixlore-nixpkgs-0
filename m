From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 10063 -> 10121
Date: Sat, 25 Jul 2026 12:54:05 +0000
Message-ID: <545597.r4779281908@nixpkgs.nixlore.dev>
In-Reply-To: <545597@nixpkgs.nixlore.dev>
References: <545597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545597#pullrequestreview-4779281908
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `llama-cpp` Nix package to a newer upstream build (`b10121`), refreshing the source and vendored npm dependency hashes to match the new revision.

**Changes:**
- Bumped `llama-cpp` version from `10063` to `10121`.
- Updated the upstream source `fetchFromGitHub` hash.
- Updated `npmDepsHash` for the UI build (`tools/ui`).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
