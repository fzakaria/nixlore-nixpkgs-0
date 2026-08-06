From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Thu, 06 Aug 2026 20:05:55 +0000
Message-ID: <549465.r4877721582@nixpkgs.nixlore.dev>
In-Reply-To: <549465@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#pullrequestreview-4877721582
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thank you very much for this PR. I've seen the upcoming change, but didn't split meta and instagram yet. I really like your approach to keep the same package and module as these variants are pretty much the same with only some differences like the used binary or config options.

I've commented on some lines that I think should get another look at.
Feel free to comment your opinions on them, so I and future users can understand these changes or reasonings better.

To be honest, I've never used this bridge before, but am only updating it monthly with the other mautrix bridges. As long as they don't mention a breaking change (which was teasered this time, but not final), I think, it's fine and useful for mautrix users.

Please leave the final say to the maintainers or commiters, as I, as a non-user, shouldn't do final decisions.
Generally, I'm aiming to combine the mautrix packages as much as possible like you wrote at the PR comment - or keep them at least as similar as possible.

Have a great day!

Edit:
I'm sorry for confusing line previews around the comments or writing mistakes.
Have a great day!
