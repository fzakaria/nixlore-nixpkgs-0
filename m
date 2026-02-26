From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tor-browser: 15.0.6 -> 15.0.7
Date: Thu, 26 Feb 2026 15:09:25 +0000
Message-ID: <494369.r3861613357@nixpkgs.nixlore.dev>
In-Reply-To: <494369@nixpkgs.nixlore.dev>
References: <494369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494369#pullrequestreview-3861613357
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on x86_64-linux and i686-linux, and browsed a few websites on x86_64-linux just fine.

I'm not sure why merge CI isn't happy? https://www.githubstatus.com/ says GitHub is alive (except for Copilot), but some other PRs which had CI run at the same time seem to be similarly getting 500s. A rerun now might work, since some other PRs have managed to be merged in the last few minutes?

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
