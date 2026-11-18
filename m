From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starsector: 0.98a-RC8 -> 0.98.5a-RC7
Date: Wed, 18 Nov 2026 04:41:29 +0000
Message-ID: <587337.c6969262389@nixpkgs.nixlore.dev>
In-Reply-To: <587337@nixpkgs.nixlore.dev>
References: <587337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587337#issuecomment-6969262389
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, split into two commits.

`9a0117b` is the version and hash bump on its own, and `0b93cff` adds me to the maintainers list. The tree is unchanged from what you reviewed, so there's nothing new to check beyond the history.

I re-ran `nixpkgs-review pr 587337` against the new head and updated the attestation in the body. Still 1 package built, no warnings.

And no worries on the delay, thanks for looking at it.
