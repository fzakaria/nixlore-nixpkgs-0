From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] kdePackages: various: split `doc` and `man` outputs (from `out`) for some applicable packages
Date: Thu, 11 Jun 2026 16:59:55 +0000
Message-ID: <528199.c4682983952@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199#issuecomment-4682983952
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not disagreeing with anything either of you are saying... but just because some optimizations are more impactful than others doesn't mean we shouldn't implement the less impactful (but essentially free) optimizations, right?

I wouldn't throw away a $5 bill even if I think I might get a $100 bill later (but these $100 bills in question, the stripping and static fixes, have been discussed for years and nothing is being done about it. We 're actually working on the outputs optimizations now.)
