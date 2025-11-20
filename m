From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 14:23:31 +0000
Message-ID: <463147.c3558327997@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3558327997
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think such an automation hosted by our package maintainer is a good idea.

Could you explain why?
Sure, we would loose the convenience of the update bot, but a lot of packages don't have that anyway.
Any other downsides?

> If the traffic is not handleable by the self hosted cgit then any git platform like GitHub, GitLab, codeberg or anything else should be used.

Sure, but it seems upstream doesn't want to do that.  Now what?
