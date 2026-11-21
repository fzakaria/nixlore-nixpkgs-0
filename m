From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pydantic: 2.13.4 -> 2.14.4
Date: Sat, 21 Nov 2026 21:30:31 +0000
Message-ID: <585214.c7069522761@nixpkgs.nixlore.dev>
In-Reply-To: <585214@nixpkgs.nixlore.dev>
References: <585214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585214#issuecomment-7069522761
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may need this in release-26.11 because it's a [security](https://github.com/NixOS/nixpkgs/issues/591283) release. @mweinelt do we backport it after branch-off then? Or should we consider cherry-picks for release-26.11? (They would be substantial.)
