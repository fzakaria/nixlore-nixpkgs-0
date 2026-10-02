From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Fri, 02 Oct 2026 17:59:28 +0000
Message-ID: <569160.c5958251380@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5958251380
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that [`maintainers/README` -> Maintainer teams](https://github.com/NixOS/nixpkgs/tree/master/maintainers#maintainer-teams) already has a [Synced GitHub teams](https://github.com/NixOS/nixpkgs/tree/master/maintainers#synced-github-teams) section, but clearly it's hard to find and it's actual content does gloss over some of the finer details.

I've opened https://github.com/NixOS/nixpkgs/pull/569529 to improve those docs and marked it as closing this issue. I still don't have any ideas for actually improving the process or making the docs more discoverable.

> My sense is that the NixOS/org repo is likely the best place for this documentation and issue-raising.

I can see how general documentation about team processes could belong there. I see this specific issue as more focused on how GitHub teams relate to Nixpkgs' maintainer teams, but maybe the Nixpkgs docs could link to relevant org-docs if/when they're added?
