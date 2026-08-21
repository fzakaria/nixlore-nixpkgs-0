From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.17.0 -> 6.18.1
Date: Fri, 21 Aug 2026 16:56:54 +0000
Message-ID: <555139.r4995579948@nixpkgs.nixlore.dev>
In-Reply-To: <555139@nixpkgs.nixlore.dev>
References: <555139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555139#pullrequestreview-4995579948
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `stm32cubemx` package to the latest upstream release by bumping the version and updating the fixed-output derivation hash so the new upstream ZIP can be fetched reproducibly.

**Changes:**
- Bumped `stm32cubemx` from `6.17.0` to `6.18.1`.
- Updated the `fetchzip` `hash` to match the new upstream archive.

---

💡 Add a `code-review` agent skill </NixOS/nixpkgs/new/master?filename=.github/skills/code-review/SKILL.md> or configure MCP servers for context-aware, tailored reviews. Learn more in the docs. <https://docs.github.com/en/copilot/how-tos/use-copilot-agents/request-a-code-review/use-code-review#mcp-servers-and-agent-skills>
