From: "bYeo15" <bYeo15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 20 Jul 2026 22:40:40 +0000
Message-ID: <534657.c5027963156@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5027963156
X-GitHub-Login: bYeo15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as by experiments performed ...

Without an AGENTS.md, the PR was easy to identify as fully automated, as it lacked proper attribution. This is an easy ban.

With an AGENTS.md, the PR required the absolute bare minimum effort to submit, while still being slop. However, it was compliant w/ the attribution policy, and so harder to trivially detect. Just "mentioning" the policy is worthless if the user is so pathetically lazy that they can't even be bothered to read it themself.

Is this even achieving the desired effect? This seems like it makes it easier to submit almost-entirely-automated slop in a way that is harder to detect.

> we should close it and open a new [PR]

Why do you expect another PR to go any differently? Those pushing for AI have failed to; 1. address any of the ethical concerns surrounding AI, 2. justify it's value as a tool for nixpkgs. Until these things have been done, I see no reason any PR adding an AGENTS.md file would be more positively received.
