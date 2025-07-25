From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsoup_2_4: mark vulnerable
Date: Fri, 25 Jul 2025 22:45:43 +0000
Message-ID: <427813.c3120593453@nixpkgs.nixlore.dev>
In-Reply-To: <427813@nixpkgs.nixlore.dev>
References: <427813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427813#issuecomment-3120593453
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, and fair enough. Though real blockers even to a security PR could exist, particularly if channel blockers have unmitigated dependencies on this. E.g. the mate and cinnamon tests would have qualified, and i am not super sure how to find those, short of trying to replicate and build all channel blockers locally. And i don't know how i would even do that. But, yes, phrasing could have been better...
