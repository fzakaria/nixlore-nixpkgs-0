From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: 1.93.129 -> 1.93.136
Date: Sat, 15 Aug 2026 01:22:39 +0000
Message-ID: <552835.r4942314123@nixpkgs.nixlore.dev>
In-Reply-To: <552835@nixpkgs.nixlore.dev>
References: <552835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552835#pullrequestreview-4942314123
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Brave browser package definitions in nixpkgs to the latest upstream release for both the standard and “origin” flavors.

**Changes:**
- Bump `brave` from `1.93.129` to `1.93.136`.
- Bump `brave-origin` from `1.93.129` to `1.93.136`.
- Refresh per-platform source hashes for the updated release artifacts (Linux `.deb` and Darwin arm64 `.zip`).

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/networking/browsers/brave/packages/brave.nix | Version/hash update for Brave release artifacts. |
| pkgs/applications/networking/browsers/brave/packages/brave-origin.nix | Version/hash update for Brave “origin” release artifacts. |

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
