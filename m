From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: 1.11.8 -> 1.12.1
Date: Tue, 04 Aug 2026 12:51:58 +0000
Message-ID: <542017.c5179335165@nixpkgs.nixlore.dev>
In-Reply-To: <542017@nixpkgs.nixlore.dev>
References: <542017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542017#issuecomment-5179335165
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would wait with that. I choose proposing to add the `knownVulnerabilities` in question because i would like to see structural change (i.e. additional maintainer(s)).
Otherwise we're probably in the same situation rather shortly again when the next vulnerability within nginx is discovered putting the angie users back into a risky situation.

If i would've have thought merging this PR is all what's required to improve the situation i would've just tried to get that done.
