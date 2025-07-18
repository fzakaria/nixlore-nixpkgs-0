From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Fri, 18 Jul 2025 07:04:10 +0000
Message-ID: <425831.c3087493152@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3087493152
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review being given further importance with the shortened list

I'm going to reject this. `nixpkgs-review` is not given further importance here. All items are shortened, so this doesn't stand out more than before.

Also, *lowering nixpkgs-review importance* is probably *even more* controversial, thus I won't go that way here.

> The "Tested" section not mentioning that tests aren't applicable to most PRs

I reverted "Tested" to "Tested, as applicable" as before. It's a duplicate with the inline comment above, so will propose its removal later on again.

> I think we've established that the footer change doesn't meet the bar for consensus this PR is aiming for, so maybe we should save further discussion for after we figure out whether we want to try to keep it at all, elsewhere :)

Removed the commit about the footer, will bring back an entire removal first and once that question is solved we can discuss this again, if still needed.
