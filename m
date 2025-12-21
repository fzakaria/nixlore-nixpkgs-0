From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asus-ec-sensors: 0.1.0-unstable-2025-01-10 -> 0.1.0-unstable-2025-12-11
Date: Sun, 21 Dec 2025 17:12:31 +0000
Message-ID: <473022.r3601831254@nixpkgs.nixlore.dev>
In-Reply-To: <473022@nixpkgs.nixlore.dev>
References: <473022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473022#pullrequestreview-3601831254
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `asus-ec-sensors` kernel module to the latest upstream version from January 10, 2025 to December 11, 2025, bringing support for many additional ASUS motherboard chipsets. The update also adds a new maintainer to the package.

- Updates package to git revision from 2025-12-11, adding support for numerous new motherboard models
- Adds mariolopjr as a co-maintainer of the package
- Updates source revision hash accordingly

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/os-specific/linux/asus-ec-sensors/default.nix | Updates version string, git revision, hash, and adds new maintainer to the package |
| maintainers/maintainer-list.nix | Adds mariolopjr to the maintainer list with proper formatting and alphabetical placement |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
