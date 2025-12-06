From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocities-deploy: init at 0.1.21
Date: Sat, 06 Dec 2025 17:17:46 +0000
Message-ID: <468347.r3547946426@nixpkgs.nixlore.dev>
In-Reply-To: <468347@nixpkgs.nixlore.dev>
References: <468347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468347#pullrequestreview-3547946426
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new package `neocities-deploy` version 0.1.20 to nixpkgs. This is a Rust-based command-line tool for deploying and managing Neocities sites, including uploading files and listing remote content.

**Key Changes:**
- Adds a new Rust package using `buildRustPackage`
- Disables test suite due to impure tests
- Configures package metadata with GPL-3 license

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
