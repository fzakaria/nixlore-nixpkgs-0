From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 04:44:12 +0000
Message-ID: <570711.c6009501318@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6009501318
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AGENTS.md covers mostly all harnesses apart from Claude by Anthropic. For that we symlink the AGENT.md file to CLAUDE.md. This exception is not needed for any other major harness that I know of.

I believe recent models of Claude (or the harness itself?) look into AGENTS.md *when* CLAUDE.md is missing. With that said I still believe it is ENTIRELY the user's own responsibility to ensure that this agent---which is mostly unwelcome here if you couldn't tell---behaves as expected by the repository guidelines. Second time is not the charm.
