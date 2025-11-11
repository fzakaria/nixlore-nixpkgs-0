From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3: 3.2.24 -> 3.2.26; sdl2-compat: 2.32.56 -> 2.32.58
Date: Tue, 11 Nov 2025 14:19:19 +0000
Message-ID: <457099.c3517139408@nixpkgs.nixlore.dev>
In-Reply-To: <457099@nixpkgs.nixlore.dev>
References: <457099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457099#issuecomment-3517139408
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next is almost ready to be merged, and the current consensus is to run a new staging for master right after. Assuming ffplay works, it is imo not enough of a big deal to warrant the rebuilds this late in the cycle. Feel free to open a fix PR against `staging` though, we should get that fixed next cycle. Whether you pick the patch or bump to `-unstable` is your call to make, i am happy to do either.
