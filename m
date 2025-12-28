From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundler: 2.7.2 -> 4.0.4
Date: Sun, 28 Dec 2025 14:37:24 +0000
Message-ID: <474813.r3614710099@nixpkgs.nixlore.dev>
In-Reply-To: <474813@nixpkgs.nixlore.dev>
References: <474813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474813#pullrequestreview-3614710099
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates bundler from version 2.7.2 to 4.0.3, representing a major version bump. The update also includes a corresponding rubygems package update to version 4.0.3, as bundler is part of the rubygems project.

- Updates bundler package to version 4.0.3 with new hash
- Updates rubygems to version 4.0.3 with new hash

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/bu/bundler/package.nix | Updates bundler version from 2.7.2 to 4.0.3 and updates the source SHA256 hash |
| pkgs/development/interpreters/ruby/rubygems/default.nix | Updates rubygems version from 3.7.2 to 4.0.3 and updates the source hash |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
