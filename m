From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Fri, 13 Mar 2026 19:24:17 +0000
Message-ID: <494349.c4057459461@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4057459461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now merged https://github.com/NixOS/nixpkgs/pull/496902, so we should start getting notifications. I also created https://github.com/orgs/NixOS/projects/111 with public view access and team write access to track the work. For now we'll need to add items manually when we get a notification (which is limited to one person) and see that it originated from the team. But if we miss something we can still [list all PRs that the team was requested for](https://github.com/NixOS/nixpkgs/pulls?q=team-review-requested%3ANixOS%2Fsecurity-review) and add them. @balsoft will work on automating this soon.

Just to demonstrate what this looks like, see the above timeline entries (ignore the closing/reopening, I now turned off the automation that does this, as well as automation that marks PRs as done in the project if they're merged).
