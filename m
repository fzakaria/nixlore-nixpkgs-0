From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: 3.192.0 -> 3.234.0
Date: Wed, 01 Jul 2026 12:45:36 +0000
Message-ID: <516851.c4854985233@nixpkgs.nixlore.dev>
In-Reply-To: <516851@nixpkgs.nixlore.dev>
References: <516851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851#issuecomment-4854985233
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @niklasravnsborg, great work on getting `pulumi-bun` packaged! I've been working on #536699 which updates Pulumi to 3.248.0. I think I also got the tests passing without fully disabling them (locally it seems to work, but I'm waiting for OfBorg to pick it up for the final verdict.)

Would you mind if I cherry-picked your `pulumi-bun` and maintainer add commits into my PR and added you as a co-author so we can consolidate efforts? 

I think it would be nice if we could get the best of both of our PR's this way. I also plan to maintain the pulumi packages more actively so in the future these kinds of updates can get merged quicker.

Edit: feel free to reach out to me at the email address mentioned on my github profile if you want to discuss details.
