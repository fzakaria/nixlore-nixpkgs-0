From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{32,33}: move to pkgs/by-name
Date: Fri, 13 Mar 2026 13:31:16 +0000
Message-ID: <498519.c4055088270@nixpkgs.nixlore.dev>
In-Reply-To: <498519@nixpkgs.nixlore.dev>
References: <498519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498519#issuecomment-4055088270
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your response!

This was merely a reaction to by-name being pushed without reasonable solutions for that leaving people with a red CI which is kinda misleading IMHO. While I'm aware that I can ignore this, it's not really clear from the error message in CI that this is an OK thing to do.

But given your response here I feel like we're actually on the same page: by-name is a good solution for the majority of packages, but there are painpoints for cases like this. Thanks a lot for your response, that's appreciated!

Given that there's no hard requirement for the move, I'm going to reject that PR and awaiting a better solution (I don't have one off the top of my head) for this problem.
