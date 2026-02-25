From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.53.0 -> 0.51.2
Date: Wed, 25 Feb 2026 15:18:50 +0000
Message-ID: <494027.c3960025351@nixpkgs.nixlore.dev>
In-Reply-To: <494027@nixpkgs.nixlore.dev>
References: <494027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494027#issuecomment-3960025351
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happened here? It should be upgraded to 0.54.0, not downgraded to 0.51.2 😕

~~Nvm, upstream messed up tagging I think...~~

On the Discord I got some clarification:

> 0.54.0 is the latest release
> 0.51.2 is a manual backfill because the job that is supposed to make the tag did not work

So it should be 0.54.0 and not 0.51.2 for the update.

I wonder if there is a way to get the update bot to fix the version right here... 🤔
