From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Fri, 24 Jul 2026 05:34:30 +0000
Message-ID: <544374.r4770389632@nixpkgs.nixlore.dev>
In-Reply-To: <544374@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374#pullrequestreview-4770389632
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This proposal has been [out there](https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4990348452) for more than a week now and has not received any significant opposition. Even though I'd personally prefer to keep even the mention of these files out, it seems like this is the kind of compromise that the community is willing to accept, and I am, too. It is also in line with how we deal with other tools, so it would really need *extra* justification to *not* do it like this.

Even with the few down votes it received, this is likely as close to community consensus we can get on a topic like this.

Merging this does not block a PR such as #534657, should this ever be agreed on - the files could just be removed from .gitignore again. But in the meantime it's a clear improvement over the status quo.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
