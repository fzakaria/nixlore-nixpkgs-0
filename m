From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Sun, 28 Jun 2026 22:13:47 +0000
Message-ID: <534657.c4827558851@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4827558851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I clicked them to either mean "I ran them or N/A" for the most part.

So "built on x86_64-linux" can only mean "I ran it", right? Because if it was N/A, you'd check the other platforms, too. So how did you build that nice `.md` file? `nix-build AGENTS.md`? I doubt it.

Thanks for clarifying anyway. That means it's not only your LLM which should not be trusted. In that case I wouldn't trust your checking the last two boxes about contributing guidelines or automation policy either. Might just mean "N/A" as well...

Vibe-checking some boxes is not better than vibe-coding PRs.

(outta here, enough has been said)
